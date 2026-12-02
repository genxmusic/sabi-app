-- 0014 Own tab on the site for "Mobile and web app development" (was under Digital basics).
alter table public.services drop constraint if exists services_category_check;
alter table public.services add constraint services_category_check
  check (category in ('digital', 'ai', 'security', 'support', 'training', 'projects', 'apps', 'domains'));
update public.services set category = 'apps' where name = 'Mobile and web app development';
