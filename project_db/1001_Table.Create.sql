-- project_db.project definition

-- Drop table

-- DROP TABLE project_db.project;

CREATE TABLE project_db.project (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	"name" varchar(255) NULL,
	client_name varchar(255) NULL,
	budget numeric(15, 2) NULL,
	start_date date NULL,
	end_date date NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT project_pkey PRIMARY KEY (id)
);


-- project_db.project_resource definition

-- Drop table

-- DROP TABLE project_db.project_resource;

CREATE TABLE project_db.project_resource (
	id bigserial NOT NULL,
	project_id int8 NULL,
	employee_id int8 NULL,
	allocation_percent int4 NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT project_resource_pkey PRIMARY KEY (id)
);


-- project_db.task definition

-- Drop table

-- DROP TABLE project_db.task;

CREATE TABLE project_db.task (
	id bigserial NOT NULL,
	project_id int8 NULL,
	assigned_to int8 NULL,
	priority varchar(50) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT task_pkey PRIMARY KEY (id)
);