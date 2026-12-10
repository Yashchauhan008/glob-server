-- migrate:up
-- what a person usually wants to keep about a real place: how to reach it and when it is open
alter table pins
  add column phone varchar(60) not null default '',
  add column website varchar(500) not null default '',
  add column opening_hours text not null default '',
  add column category varchar(80) not null default '';

-- migrate:down
alter table pins
  drop column category,
  drop column opening_hours,
  drop column website,
  drop column phone;
