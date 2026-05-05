create table if not exists seller (
  id bigserial primary key,
  display_name varchar(255) not null,
  region varchar(100) not null,
  verified_flag boolean not null default false
);

create table if not exists pet_listing (
  id bigserial primary key,
  title varchar(255) not null,
  species varchar(50) not null,
  breed varchar(100),
  age_months integer not null,
  sex varchar(20),
  short_description varchar(280) not null,
  full_description text not null,
  availability_status varchar(30) not null,
  regulated_flag boolean not null default false,
  created_at timestamp not null default current_timestamp,
  seller_id bigint references seller(id)
);