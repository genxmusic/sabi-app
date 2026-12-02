-- 0013 Own tab on the site for "Domain, business email and hosting" (was under Digital basics).
alter table public.services drop constraint if exists services_category_check;
alter table public.services add constraint services_category_check
  check (category in ('digital', 'ai', 'security', 'support', 'training', 'projects', 'domains'));
update public.services set category = 'domains' where name = 'Domain, business email and hosting';
