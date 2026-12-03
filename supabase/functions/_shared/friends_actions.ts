/**
 * `friends` routing, kept pure so Node can test it (no Deno, no network).
 * The caller always comes from the session, never from the body; every field
 * is validated here and again in SQL (20260930000100_invites_push.sql).
 */

const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const handle = /^[A-Za-z0-9_ء-ي٠-٩]{1,20}$/;

export type FriendsCall = { fn: string; args: Record<string, unknown> };

/** Actions that seat nobody but still need the caller in the room. */
export const needsMembership = new Set(["invite", "inviteGroup"]);

function page(value: unknown): number | null {
  if (value == null) return 0;
  return Number.isInteger(value) && (value as number) >= 0 && (value as number) <= 50
    ? value as number
    : null;
}

/** The RPC for one request body, or null when the body is not acceptable. */
export function friendsCall(body: Record<string, unknown>, userId: string): FriendsCall | null {
  const action = String(body.action ?? "status");
  const target = body.userId == null ? null : String(body.userId);
  if (target != null && !uuid.test(target)) return null;
  switch (action) {
    case "status":
      return { fn: "friends_status", args: { p_user: userId } };
    case "request":
      return target ? { fn: "friend_request", args: { p_user: userId, p_target: target } } : null;
    case "respond":
      if (!target || typeof body.accept !== "boolean") return null;
      return { fn: "friend_respond", args: { p_user: userId, p_target: target, p_accept: body.accept } };
    case "remove":
      return target ? { fn: "friend_remove", args: { p_user: userId, p_target: target } } : null;
    case "invite": {
      // A friend by id (as before) or anyone found by search, by handle.
      const roomId = String(body.roomId ?? "");
      const h = body.handle == null ? null : String(body.handle);
      if (!uuid.test(roomId)) return null;
      if ((target == null) === (h == null)) return null;
      if (h != null && !handle.test(h)) return null;
      return {
        fn: "room_invite_send",
        args: { p_user: userId, p_handle: h, p_target: target, p_room: roomId.toLowerCase() },
      };
    }
    case "inbox":
      return { fn: "invites_inbox", args: { p_user: userId } };
    case "respondInvite": {
      const id = String(body.inviteId ?? "");
      if (!uuid.test(id) || typeof body.accept !== "boolean") return null;
      return { fn: "invite_respond", args: { p_user: userId, p_invite: id.toLowerCase(), p_accept: body.accept } };
    }
    case "hello": {
      const name = typeof body.name === "string" ? body.name : "";
      if (name.trim().length < 1 || name.length > 40) return null;
      const gender = ["male", "female"].includes(String(body.gender)) ? String(body.gender) : "unspecified";
      const tz = typeof body.tz === "string" ? body.tz : "";
      const locale = typeof body.locale === "string" ? body.locale : "";
      return {
        fn: "directory_hello",
        args: {
          p_user: userId, p_name: name, p_gender: gender,
          p_country: countryFrom(tz, locale), p_lang: languageFrom(locale),
        },
      };
    }
    // The name rule alone, read-only: asked before a profile name is saved.
    // (`hello` both checks and publishes, and for an existing entry it keeps
    // the old name silently, so it cannot answer this question.)
    case "nameCheck": {
      const name = typeof body.name === "string" ? body.name.trim() : "";
      if (name.length < 1 || name.length > 40) return null;
      return { fn: "safety_name_allowed", args: { p_text: name, p_kind: "name" } };
    }
    case "me":
      return { fn: "directory_me", args: { p_user: userId } };
    case "setHandle": {
      const h = typeof body.handle === "string" ? body.handle.trim() : "";
      return /^[A-Za-z0-9_ء-ي٠-٩]{3,20}$/.test(h)
        ? { fn: "directory_set_handle", args: { p_user: userId, p_handle: h } }
        : null;
    }
    case "prefs": {
      const s = body.searchable, m = body.strangerInvites;
      if (s != null && typeof s !== "boolean") return null;
      if (m != null && typeof m !== "boolean") return null;
      if (s == null && m == null) return null;
      return {
        fn: "directory_prefs",
        args: { p_user: userId, p_searchable: s ?? null, p_stranger_invites: m ?? null },
      };
    }
    case "search": {
      const q = typeof body.query === "string" ? body.query : "";
      const p = page(body.page);
      if (q.length > 40 || p == null) return null;
      return { fn: "directory_search", args: { p_user: userId, p_query: q, p_page: p } };
    }
    case "discover": {
      const filter = body.filter == null ? null : String(body.filter);
      const p = page(body.page);
      if (p == null || (filter != null && !["near", "online", "played", "level"].includes(filter))) return null;
      return { fn: "directory_discover", args: { p_user: userId, p_filter: filter, p_page: p } };
    }
    case "registerPush": {
      const token = typeof body.token === "string" ? body.token : "";
      const platform = String(body.platform ?? "");
      if (token.length < 20 || token.length > 4096 || !["android", "web"].includes(platform)) return null;
      // The build lets an update notice skip a device that already has it.
      const build = Number.isInteger(body.build) && Number(body.build) >= 1 && Number(body.build) <= 100000
        ? Number(body.build) : null;
      return { fn: "push_token_register", args: { p_user: userId, p_token: token, p_platform: platform, ...(build === null ? {} : { p_build: build }) } };
    }
    case "unregisterPush": {
      // The settings switch: this device stops receiving anything.
      const token = typeof body.token === "string" ? body.token : "";
      if (token.length < 20 || token.length > 4096) return null;
      return { fn: "push_token_drop", args: { p_token: token } };
    }
    // «فكّرني لما ناس تتجمع»: the caller's own watch, on or off.
    case "watchRooms":
      return typeof body.on === "boolean"
        ? { fn: "room_watch_set", args: { p_user: userId, p_on: body.on } }
        : null;
    case "watchRoomsStatus":
      return { fn: "room_watch_get", args: { p_user: userId } };
    // S2: a request by exact @handle (the leading @ is optional).
    case "requestByHandle": {
      const h = typeof body.handle === "string" ? body.handle.trim().replace(/^@/, "") : "";
      return handle.test(h)
        ? { fn: "friend_request_by_handle", args: { p_user: userId, p_handle: h } }
        : null;
    }
    // S6: the privacy row; no field reads it as it is.
    case "privacy": {
      const w = body.whoCanAdd, o = body.showOnline, s = body.searchable, a = body.shareActivity;
      if (w != null && !["everyone", "tablemates", "nobody"].includes(String(w))) return null;
      if (o != null && typeof o !== "boolean") return null;
      if (s != null && typeof s !== "boolean") return null;
      if (a != null && typeof a !== "boolean") return null;
      return {
        fn: "directory_privacy",
        args: {
          p_user: userId, p_who_can_add: w ?? null, p_show_online: o ?? null,
          p_searchable: s ?? null, p_share_activity: a ?? null,
        },
      };
    }
    // S3: «يلا نلعب؟» and its three answers.
    case "ping": {
      const kind = String(body.kind ?? "");
      if (!target || !["lets_play", "coming", "five_min", "not_now"].includes(kind)) return null;
      return { fn: "friend_ping", args: { p_user: userId, p_target: target, p_kind: kind } };
    }
    case "pings":
      return { fn: "friend_pings_inbox", args: { p_user: userId } };
    // People search: anybody's public profile, by @handle (the leading @ is
    // optional).
    case "profileByHandle": {
      const h = typeof body.handle === "string" ? body.handle.trim().replace(/^@/, "") : "";
      return handle.test(h)
        ? { fn: "directory_profile", args: { p_user: userId, p_handle: h } }
        : null;
    }
    // S4: a friend's face and our finished-match history.
    case "profile":
      return target ? { fn: "friend_profile", args: { p_user: userId, p_target: target } } : null;
    // Improvement 5: the news tab, and one emoji on a friend's line.
    case "feed":
      return { fn: "friend_feed", args: { p_user: userId } };
    case "react": {
      const id = body.activityId, e = body.emoji;
      if (typeof id !== "number" || !Number.isInteger(id) || id <= 0) return null;
      if (e != null && !["👏", "🔥", "😂"].includes(String(e))) return null;
      return { fn: "friend_react", args: { p_user: userId, p_activity: id, p_emoji: e ?? null } };
    }
    // Improvement 1: «الشلة».
    case "groupSave": {
      const id = body.id == null ? null : String(body.id);
      const name = typeof body.name === "string" ? body.name.trim() : "";
      const members = Array.isArray(body.members) ? body.members.map(String) : null;
      if (id != null && !uuid.test(id)) return null;
      if (!name || name.length > 40 || !members || members.length === 0 || members.length > 15) return null;
      if (!members.every((m) => uuid.test(m))) return null;
      return { fn: "friend_group_save", args: { p_user: userId, p_id: id, p_name: name, p_members: members } };
    }
    case "groupDelete": {
      const id = String(body.id ?? "");
      return uuid.test(id) ? { fn: "friend_group_delete", args: { p_user: userId, p_id: id } } : null;
    }
    case "inviteGroup": {
      const g = String(body.groupId ?? ""), r = String(body.roomId ?? "");
      return uuid.test(g) && uuid.test(r)
        ? { fn: "friend_group_invite", args: { p_user: userId, p_group: g, p_room: r } }
        : null;
    }
    default:
      return null;
  }
}

/**
 * A coarse country (ISO 3166 alpha-2) from the device time-zone name, else
 * the region of the device locale. Never coordinates, never the IP.
 */
export function countryFrom(tz: string, locale: string): string | null {
  const fromTz = TZ_COUNTRY[tz.trim()];
  if (fromTz) return fromTz;
  const region = /^[a-z]{2,3}[-_]([A-Za-z]{2})\b/i.exec(locale.trim())?.[1];
  return region ? region.toUpperCase() : null;
}

export function languageFrom(locale: string): string | null {
  const lang = /^([a-z]{2})\b/i.exec(locale.trim())?.[1];
  return lang ? lang.toLowerCase() : null;
}

// The zones our players live in: the Arab world first, then where its
// diaspora plays most. An unknown zone falls back to the locale's region.
const TZ_COUNTRY: Record<string, string> = {
  "Africa/Cairo": "EG", "Egypt": "EG",
  "Asia/Riyadh": "SA", "Asia/Dubai": "AE", "Asia/Kuwait": "KW", "Asia/Qatar": "QA",
  "Asia/Bahrain": "BH", "Asia/Muscat": "OM", "Asia/Amman": "JO", "Asia/Beirut": "LB",
  "Asia/Damascus": "SY", "Asia/Baghdad": "IQ", "Asia/Gaza": "PS", "Asia/Hebron": "PS",
  "Asia/Aden": "YE", "Africa/Tripoli": "LY", "Libya": "LY", "Africa/Tunis": "TN",
  "Africa/Algiers": "DZ", "Africa/Casablanca": "MA", "Africa/El_Aaiun": "MA",
  "Africa/Khartoum": "SD", "Africa/Nouakchott": "MR", "Africa/Mogadishu": "SO",
  "Africa/Djibouti": "DJ", "Indian/Comoro": "KM", "Asia/Jerusalem": "IL",
  "Europe/Istanbul": "TR", "Asia/Istanbul": "TR", "Asia/Tehran": "IR",
  "Europe/London": "GB", "Europe/Dublin": "IE", "Europe/Paris": "FR", "Europe/Berlin": "DE",
  "Europe/Amsterdam": "NL", "Europe/Brussels": "BE", "Europe/Rome": "IT", "Europe/Madrid": "ES",
  "Europe/Stockholm": "SE", "Europe/Oslo": "NO", "Europe/Copenhagen": "DK", "Europe/Vienna": "AT",
  "Europe/Zurich": "CH", "Europe/Athens": "GR",
  "America/New_York": "US", "America/Chicago": "US", "America/Denver": "US",
  "America/Los_Angeles": "US", "America/Phoenix": "US", "America/Detroit": "US",
  "America/Toronto": "CA", "America/Vancouver": "CA", "America/Montreal": "CA",
  "Australia/Sydney": "AU", "Australia/Melbourne": "AU", "Asia/Kolkata": "IN",
  "Asia/Karachi": "PK", "Asia/Kuala_Lumpur": "MY", "Asia/Jakarta": "ID",
};
