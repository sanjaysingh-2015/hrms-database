CREATE TABLE saas_db.feature_flag (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	feature_key varchar(100) NULL,
	is_enabled bool NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT feature_flag_pkey PRIMARY KEY (id)
);

CREATE TABLE saas_db.invoice (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	amount numeric(15, 2) NULL,
	billing_date date NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT invoice_pkey PRIMARY KEY (id)
);

CREATE TABLE saas_db."plan" (
	id bigserial NOT NULL,
	"name" varchar(100) NULL,
	price_per_user numeric(12, 2) NULL,
	billing_cycle varchar(50) NULL,
	features_json jsonb NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT plan_pkey PRIMARY KEY (id)
);

CREATE TABLE saas_db."subscription" (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	plan_id int8 NULL,
	start_date date NULL,
	end_date date NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT subscription_pkey PRIMARY KEY (id)
);
CREATE INDEX idx_subscription_tenant ON saas_db.subscription USING btree (tenant_id);

CREATE TABLE saas_db.tenant (
	id bigserial NOT NULL,
	"name" varchar(255) NULL,
	"domain" varchar(255) NULL,
	country varchar(100) NULL,
	currency varchar(10) NULL,
	timezone varchar(50) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT tenant_pkey PRIMARY KEY (id)
);