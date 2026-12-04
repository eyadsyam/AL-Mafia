import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../online/online_session.dart' show SupabaseConfig;

/// Read only the public release switch. An older server or an offline launch
/// without a successful read keeps the optional rows hidden.
final newRolesAvailableProvider = FutureProvider.autoDispose<bool>((ref) async {
  if (!SupabaseConfig.isConfigured) return false;
  try {
    final flags = await Supabase.instance.client
        .from('app_config')
        .select('new_roles_enabled')
        .maybeSingle();
    return flags?['new_roles_enabled'] == true;
  } on PostgrestException {
    return false;
  }
});
