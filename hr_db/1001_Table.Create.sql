-- hr_db.department definition

-- Drop table

-- DROP TABLE hr_db.department;

CREATE TABLE hr_db.department (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	"name" varchar(100) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT department_pkey PRIMARY KEY (id)
);


-- hr_db.designation definition

-- Drop table

-- DROP TABLE hr_db.designation;

CREATE TABLE hr_db.designation (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	"name" varchar(100) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT designation_pkey PRIMARY KEY (id)
);


-- hr_db.employee definition

-- Drop table

-- DROP TABLE hr_db.employee;

CREATE TABLE hr_db.employee (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	employee_code varchar(50) NULL,
	first_name varchar(100) NULL,
	last_name varchar(100) NULL,
	email varchar(150) NULL,
	phone varchar(20) NULL,
	dob date NULL,
	gender varchar(20) NULL,
	department_id int8 NULL,
	designation_id int8 NULL,
	manager_id int8 NULL,
	date_of_joining date NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT employee_pkey PRIMARY KEY (id)
);