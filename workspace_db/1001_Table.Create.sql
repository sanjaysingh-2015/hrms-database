-- workflow_db.workflow definition

-- Drop table

-- DROP TABLE workflow_db.workflow;

CREATE TABLE workflow_db.workflow (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	"name" varchar(100) NULL,
	entity_type varchar(50) NULL,
	"version" int4 DEFAULT 1 NULL,
	is_active bool DEFAULT true NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT workflow_pkey PRIMARY KEY (id)
);


-- workflow_db.workflow_instance definition

-- Drop table

-- DROP TABLE workflow_db.workflow_instance;

CREATE TABLE workflow_db.workflow_instance (
	id bigserial NOT NULL,
	entity_type varchar(50) NULL,
	entity_id int8 NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT workflow_instance_pkey PRIMARY KEY (id)
);


-- workflow_db.workflow_step definition

-- Drop table

-- DROP TABLE workflow_db.workflow_step;

CREATE TABLE workflow_db.workflow_step (
	id bigserial NOT NULL,
	workflow_id int8 NULL,
	step_order int4 NULL,
	"role" varchar(50) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT workflow_step_pkey PRIMARY KEY (id)
);