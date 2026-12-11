# Fresh Avenue

A minimalist online storefront concept for fresh produce, quality meat, seafood, and health and wellness products.

## Current preview

- Responsive storefront with product categories and search
- English, Traditional Chinese, and Simplified Chinese language switching
- Shopping bag with quantity controls
- Inventory preview page at `admin.html`
- Green-and-cream visual identity

## Important: current limitations

This is an early front-end preview. Product data and cart contents are stored in the visitor's browser using local storage. The admin page is **not authenticated** and is not suitable for real business use. Checkout, live inventory synchronization, delivery rules, and payment processing are not connected.

## Next steps before launch

1. Connect a hosted database (such as Supabase) and secure owner-only authentication.
2. Move inventory management to the database so updates appear for every visitor.
3. Add a secure checkout/payment integration and order management.
4. Configure delivery and pickup areas, policies, and business contact details.
5. Enable hosting and connect a custom domain.

Never put database service-role keys, payment secret keys, or other secrets in front-end files.
