# Supabase setup and security checklist

Before launch:
- Verify `profiles.id` references `auth.users.id`.
- Replace broad profile read policies with least-privilege policies.
- Users may read/update only their own private profile fields.
- Public profile fields should be separated from private account data if public discovery is required.
- Add RLS policies for listings, orders, reports, and storage.
- Ensure owner/admin role is assigned only server-side using trusted app metadata or secure database role mapping.
- Never trust user-editable metadata or a client-supplied email to grant admin.
- Keep payment provider credentials server-side.
- Payment entitlement must be granted only after verified provider webhook/manual trusted confirmation.
- Owner-only payment ON/OFF and discount scheduling must be enforced server-side.
- Configure backups, rate limits, abuse reporting, privacy policy and terms.
