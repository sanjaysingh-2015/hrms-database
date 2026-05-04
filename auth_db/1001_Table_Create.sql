CREATE TABLE auth_db."permission" (
	id bigserial NOT NULL,
	"name" varchar(100) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT permission_pkey PRIMARY KEY (id)
);

CREATE TABLE auth_db."role" (
	id bigserial NOT NULL,
	"name" varchar(100) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT role_pkey PRIMARY KEY (id)
);

CREATE TABLE auth_db.role_permission (
	role_id int8 NOT NULL,
	permission_id int8 NOT NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	CONSTRAINT role_permission_pkey PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE auth_db."user" (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	auth0_user_id varchar(100) NULL,
	username varchar(100) NULL,
	email varchar(150) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT user_pkey PRIMARY KEY (id)
);

CREATE TABLE auth_db.user_role (
	user_id int8 NOT NULL,
	role_id int8 NOT NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	CONSTRAINT user_role_pkey PRIMARY KEY (user_id, role_id)
);