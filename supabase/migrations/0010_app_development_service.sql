-- 0010 New service: mobile and web app development (added 1 Dec 2026).
-- Customers see the service without prices and ask for a quote; the options below are Sabi's private staff price list
-- (US$, charged in leones at the daily rate in Settings). Set at West African market rates for 2026:
-- business website US$500-1,500; custom web app US$3,000-10,000; Android + iPhone app US$6,000-20,000;
-- upkeep after launch goes through the existing Monthly support plan (not added again here).
-- Admins can change everything in Admin > Services.
-- Safe to run twice: it does nothing if the service already exists.
do $$
declare v_id uuid;
begin
  if exists (select 1 from public.services where name = 'Mobile and web app development') then return; end if;

  insert into public.services (category, name, description, per_person, sort, intake_questions)
  values ('digital', 'Mobile and web app development',
    'Websites, web apps and phone apps for Android and iPhone, built for your business: customer sign-in, mobile money and card payments, an admin dashboard and text or WhatsApp messages. We publish them and look after them.',
    false, 75,
    '[
      {"id":"build","label":"What do you want built?","type":"multi","options":["Business website","Web app (works in the browser)","Android app","iPhone app","Not sure yet"],"required":true},
      {"id":"purpose","label":"What is it mainly for?","type":"select","options":["Selling online","Bookings or appointments","Customer accounts or a portal","A tool for my staff","Tickets or events","Something else"],"required":true},
      {"id":"features","label":"Which of these does it need?","type":"multi","options":["Customer sign-in","Orange Money / Afrimoney payments","Card payments","Admin dashboard","Text or WhatsApp messages","Works without internet","Reports"]},
      {"id":"users","label":"About how many people will use it?","type":"select","options":["Under 100","100 to 1,000","1,000 to 10,000","More than 10,000","Not sure"]},
      {"id":"existing","label":"Do you already have a website or app we would replace or add to?","type":"yesno"},
      {"id":"brand","label":"Do you have a logo and brand colours?","type":"yesno"}
    ]'::jsonb)
  returning id into v_id;

  insert into public.service_options (service_id, name, subtitle, price_usd, monthly_usd, is_quote, sort) values
    (v_id, 'Business website', 'Up to 5 pages, mobile-friendly, contact and WhatsApp buttons', 800, 30, false, 1),
    (v_id, 'Web app', 'US$3,000 to 10,000, quoted', 0, 0, true, 2),
    (v_id, 'Mobile app (Android and iPhone)', 'US$6,000 to 20,000, quoted', 0, 0, true, 3);
end $$;
