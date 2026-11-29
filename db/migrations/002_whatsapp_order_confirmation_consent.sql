-- WhatsApp order-confirmation consent for website orders.
-- Run this migration in Supabase before deploying the application changes.
begin;

alter table public.orders
  add column if not exists whatsapp_order_updates_opt_in boolean not null default false;

alter table public.orders
  add column if not exists whatsapp_order_updates_opted_in_at timestamptz;

comment on column public.orders.whatsapp_order_updates_opt_in is
  'Customer consent to receive an order confirmation through WhatsApp.';
comment on column public.orders.whatsapp_order_updates_opted_in_at is
  'Timestamp when the customer gave WhatsApp order-confirmation consent.';

commit;
