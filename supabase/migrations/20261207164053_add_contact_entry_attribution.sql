-- Store where the visit that led to an inquiry started.
-- landing_page: first page path opened in the browser tab (no query string)
-- referrer_host: host name of the referrer at that first page (no path)
alter table emplay_hp.contacts add column if not exists landing_page text;
alter table emplay_hp.contacts add column if not exists referrer_host text;

comment on column emplay_hp.contacts.landing_page is 'First page path opened in the browser tab that sent the inquiry (no query string)';
comment on column emplay_hp.contacts.referrer_host is 'Referrer host name at the first page of that browser tab (no path)';

notify pgrst, 'reload schema';
