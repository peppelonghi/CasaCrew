/// Supabase RPC function names.
abstract final class SupabaseRpc {
  static const String claimInvitations = 'claim_invitations';
}

/// Supabase table names.
abstract final class SupabaseTables {
  static const String memberships = 'memberships';
}

/// Nomi delle Edge Function, per `SupabaseClient.functions.invoke`.
abstract final class SupabaseEdgeFunctions {
  static const String importListing = 'import-listing';
  static const String writePropertyText = 'write-property-text';
  static const String writeTopicPost = 'write-topic-post';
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
