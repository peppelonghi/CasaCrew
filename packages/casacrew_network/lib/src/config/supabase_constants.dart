/// Supabase RPC function names.
abstract final class SupabaseRpc {
  static const String claimInvitations = 'claim_invitations';
}

/// Supabase table names.
abstract final class SupabaseTables {
  static const String memberships = 'memberships';
}

/// Supabase Edge Function paths.
abstract final class SupabaseEdgeFunctions {
  static const String importListing = '/functions/v1/import-listing';
}

/// Supabase JSON response/error keys.
abstract final class SupabaseApiKeys {
  static const String code = 'code';
}

/// Supabase column names.
abstract final class SupabaseColumns {
  static const String organizationId = 'organization_id';
  static const String role = 'role';
  static const String userId = 'user_id';
}
