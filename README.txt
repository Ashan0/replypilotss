ReplyPilot — Supabase-integrated build
=======================================

Files:
- replypilot-supabase.html   The full app (single file: HTML+CSS+JS). Upload/open this.
- 01-supabase-rls-setup.sql  Run FIRST — enables RLS on users_data, products, messages.
- 02-supabase-kb-tables.sql  Run SECOND — creates the 8 AI Knowledge Center tables
                              (kb_company_information, kb_services, kb_faqs, kb_shipping_information,
                              kb_payment_information, kb_policies, kb_business_rules) and extends
                              the products table with the new Product fields.

Setup order:
1. Open the Supabase SQL editor for your project.
2. Run 01-supabase-rls-setup.sql.
3. Run 02-supabase-kb-tables.sql.
4. Open replypilot-supabase.html in a browser (or host it) — sign up, and the
   AI Knowledge Center (Knowledge Base nav item) will be live against your database.

Notes:
- Product/Service/Image uploads use local blob preview URLs in this build (no
  Supabase Storage bucket was configured) — swap in Storage upload calls when
  you're ready to persist files permanently.
- AI Assistant tone/toggle settings remain local-only (no dedicated table was
  requested for them).
