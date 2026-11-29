# WhatsApp order confirmations

The website sends a WhatsApp order confirmation after a regular checkout is saved, and only when the customer checks the WhatsApp consent box. Duplicate checkout retries do not send another confirmation. WhatsApp send failures do not block order placement.

## Meta template

Create and get approval for a **Utility** message template in WhatsApp Manager with:

- Name: `club_boils_order_confirmation`
- Language: `English (US)` (`en_US`)
- Body:

```text
Good day 👋🏽

Just confirming your order with The Club Boils for your scheduled {{1}} on {{2}} (Order #{{3}}).

If everything is correct, please reply CONFIRMED.
If you need to make any changes, let us know as soon as possible.

Thank you for choosing The Club Boils 🔥 We appreciate your support!
```

Use examples such as `delivery`, `Saturday, November 29, 2026`, and `CB-1234` for the three placeholders. The live site substitutes the actual fulfilment type, scheduled date, and order number. The wording preserves the current confirmation message while covering pickup orders too.

## Site configuration

After connecting the number through Meta's WhatsApp Business Platform, set these server-side environment variables in the production host:

- `WHATSAPP_ACCESS_TOKEN` — secret access token.
- `WHATSAPP_PHONE_NUMBER_ID` — Meta's phone-number ID for +1 868 293 0570 (not the phone number itself).
- `WHATSAPP_ORDER_TEMPLATE_NAME` — optional; defaults to `club_boils_order_confirmation`.
- `WHATSAPP_TEMPLATE_LANGUAGE` — optional; defaults to `en_US`.
- `WHATSAPP_GRAPH_API_VERSION` — optional; defaults to `v27.0`.

Never put the access token in source control or a client-side environment variable.

## Deployment order

1. Run `db/migrations/002_whatsapp_order_confirmation_consent.sql` in the Supabase SQL Editor.
2. Connect the phone number through Meta's supported WhatsApp Business app and API onboarding flow; approve the template above.
3. Add the server-side environment variables to the production host.
4. Deploy the application branch.

If the WhatsApp credentials are missing or Meta rejects the send, order placement still succeeds and the failure is logged without logging customer message contents or credentials.
