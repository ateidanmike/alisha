// License Registry settings.
// Leave both values empty to run from records.json (lookups work for everyone;
// edits made on the page stay in that browser only).
// Fill them in to use a shared Supabase database — see README.md.
window.REGISTRY_CONFIG = {
  supabaseUrl: "",      // e.g. "https://abcd1234.supabase.co"
  supabaseAnonKey: "",  // Project Settings → API → anon public key
  table: "records"
};
