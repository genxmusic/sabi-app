-- 0011 New service: domains, business email and hosting (added 1 Dec 2026).
-- The only gap left after comparing suggestions with the services Sabi already offers (mobile money set-up,
-- WhatsApp AI, automation projects, support plans, cyber security and training are all covered).
-- Private staff prices (US$, charged in leones at the daily rate). Business email resold on Google Workspace
-- Business Starter (US$8.40 a user a month, month to month) or Microsoft 365, with a small margin.
-- Safe to run twice.
do $$
declare v_id uuid;
begin
  if exists (select 1 from public.services where name = 'Domain, business email and hosting') then return; end if;

  insert into public.services (category, name, description, per_person, sort, intake_questions)
  values ('digital', 'Domain, business email and hosting',
    'Your own web address and professional email (you@yourbusiness.com), set up on your phones and computers, with your website kept online, backed up and renewed on time.',
    false, 76,
    '[
      {"id":"domain","label":"Do you already have a web address (domain)?","type":"select","options":["Yes","No, I need one","Not sure"],"required":true},
      {"id":"mailboxes","label":"How many email addresses do you need?","type":"number","required":true},
      {"id":"email_now","label":"What email do you use now?","type":"select","options":["Gmail or Yahoo","Business email already","None"]},
      {"id":"website","label":"Do you have a website we should host or move?","type":"yesno"}
    ]'::jsonb)
  returning id into v_id;

  insert into public.service_options (service_id, name, subtitle, price_usd, monthly_usd, is_quote, sort) values
    (v_id, 'Domain and email setup', 'Web address for the first year, email set up on all devices', 75, 0, false, 1),
    (v_id, 'Business email', 'Per mailbox, per month', 0, 10, false, 2),
    (v_id, 'Website hosting and care', 'Hosting, backups, renewals and small changes', 0, 30, false, 3);
end $$;
