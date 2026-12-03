/** Missing and invalid reports use the same compatibility path as build 23. */
export function readClientBuild(value: unknown): number | null {
  return typeof value === "number" && Number.isInteger(value) &&
      value > 0 && value <= 2147483647
    ? value
    : null;
}

export const FOUR_PLAYER_MIN_BUILD = 24;
