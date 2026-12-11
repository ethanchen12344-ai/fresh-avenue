# Fresh Avenue — setup and launch

## Website hosting

The GitHub Actions workflow publishes the site to the `gh-pages` branch after every push to `main`.

To make it public:
1. Open **Settings → Pages** in this GitHub repository.
2. Under **Build and deployment**, choose **Deploy from a branch**.
3. Choose branch **gh-pages** and folder **/ (root)**, then save.
4. GitHub will show the published URL on that page.

## Inventory database (prepared, not connected yet)

The current demo inventory is stored in each browser's local storage. It is not shared between visitors or devices and the demo admin page has no login. Do not use it for live orders.

A Supabase schema is prepared at `supabase/schema.sql`:
1. Create a Supabase project using an adult account holder if the provider's age/contract rules require it.
2. Open the project's SQL Editor and run the full `supabase/schema.sql` file.
3. Create the store owner's account under Authentication → Users.
4. Copy that account's UUID and run the final INSERT statement in the SQL file with that UUID. Only this account will be allowed to manage products.
5. Keep the Supabase project URL and publishable/anon key available for the next integration step. Never share a service-role key or put it in website JavaScript.

The storefront and admin dashboard still need their Supabase client integration and sign-in screen. The schema alone does not connect the website to the database.

## Still required before taking real orders

- Secure admin login connected to Supabase Auth.
- Shared product/inventory reads and owner-only product updates.
- Server-side checkout/payment integration (never store payment secrets in the browser).
- Order management, delivery/pickup rules, privacy policy, terms, returns/refunds, and contact details.
- Test orders and inventory updates before launch.

Payment accounts, business verification, and legal agreements may require an adult account holder. Do not collect customers' personal or payment details until the secure checkout is implemented.
