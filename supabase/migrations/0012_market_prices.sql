-- 0012 Private staff price list set to 2026 market rates (1 Dec 2026). Customers still see no prices.
-- Sources, checked 1 Dec 2026: West African and US price guides for bookkeeping set-up, WhatsApp Business API
-- platforms (Africa's Talking US$85 set-up + US$50/month; Wati from US$49/month), managed IT (Kenya about
-- US$39 a user a month; Ghana about US$110 a device a month), CCTV kits installed in Ghana (about US$190-520
-- for 4 channels), access control kits in Nigeria, small-business cyber assessments and Power BI dashboard
-- packages (about US$2,800-11,000). Prices are in US$; the app charges them in leones at the daily rate.
-- Quoted items keep is_quote = true; their price_usd is now a typical starting price for staff.

-- WhatsApp AI assistant: the old monthly fees did not cover the WhatsApp platform (about US$50 a month) and AI use
update public.service_options o set price_usd = 300, monthly_usd = 60
  from public.services s where o.service_id = s.id and s.name = 'WhatsApp AI assistant' and o.name = 'Standard';
update public.service_options o set price_usd = 750, monthly_usd = 120
  from public.services s where o.service_id = s.id and s.name = 'WhatsApp AI assistant' and o.name = 'Advanced';

-- Monthly support plan: priced per business, with a device limit so the price stays fair
update public.service_options o set monthly_usd = 50, subtitle = 'Up to 5 devices, reply within 1 business day'
  from public.services s where o.service_id = s.id and s.name = 'Monthly support plan' and o.name = 'Basic';
update public.service_options o set monthly_usd = 100, subtitle = 'Up to 10 devices, reply within 4 hours, quarterly check'
  from public.services s where o.service_id = s.id and s.name = 'Monthly support plan' and o.name = 'Standard';
update public.service_options o set monthly_usd = 200, subtitle = 'Up to 20 devices, reply within 2 hours, 7 days, CCTV check'
  from public.services s where o.service_id = s.id and s.name = 'Monthly support plan' and o.name = 'Premium';

-- CCTV and access control: packages with equipment and installation, besides the free survey
insert into public.service_options (service_id, name, subtitle, price_usd, monthly_usd, is_quote, sort)
select s.id, x.name, x.subtitle, x.price, 0, false, x.sort
  from public.services s, (values
    ('4-camera system, installed', 'Cameras, recorder, cabling, phone viewing', 450, 2),
    ('8-camera system, installed', 'Cameras, recorder, cabling, phone viewing', 850, 3),
    ('Door access control, per door', 'Fingerprint or card reader, lock and installation', 350, 4)
  ) as x(name, subtitle, price, sort)
 where s.name = 'CCTV and access control'
   and not exists (select 1 from public.service_options o where o.service_id = s.id and o.name = x.name);

-- Cyber security check: a set price for small businesses, quoted for larger ones
update public.service_options o set price_usd = 300, is_quote = false, subtitle = 'Small business, up to 10 devices'
  from public.services s where o.service_id = s.id and s.name = 'Cyber security check' and o.name = 'Security check and setup';
insert into public.service_options (service_id, name, subtitle, price_usd, monthly_usd, is_quote, sort)
select s.id, 'Larger business security review', 'US$800 to 2,500, quoted', 800, 0, true, 2
  from public.services s
 where s.name = 'Cyber security check'
   and not exists (select 1 from public.service_options o where o.service_id = s.id and o.name = 'Larger business security review');

-- Quoted items: typical starting price for staff (the ranges in the subtitles stay)
update public.service_options o set price_usd = 1500
  from public.services s where o.service_id = s.id and s.name = 'Corporate staff training' and o.name = 'Training day';
update public.service_options o set price_usd = 3000
  from public.services s where o.service_id = s.id and s.name = 'Data, automation and big projects' and o.name = 'Project';
update public.service_options o set monthly_usd = 800
  from public.services s where o.service_id = s.id and s.name = 'Data, automation and big projects' and o.name = 'Monthly retainer';
update public.service_options o set price_usd = 4000
  from public.services s where o.service_id = s.id and s.name = 'Mobile and web app development' and o.name = 'Web app';
update public.service_options o set price_usd = 8000
  from public.services s where o.service_id = s.id and s.name = 'Mobile and web app development' and o.name = 'Mobile app (Android and iPhone)';

-- Unchanged, already in line with the market: Starter business setup (US$150 / 300; bookkeeping set-up elsewhere
-- US$90-500), workshops (US$20 / 40 a person), the new website, domain, email and hosting prices.
