create table if not exists docs (
  col text not null,
  id text not null,
  data jsonb not null default '{}'::jsonb,
  ts double precision not null default 0,
  primary key (col, id)
);
alter table docs disable row level security;
grant select, insert, update, delete on docs to anon;
