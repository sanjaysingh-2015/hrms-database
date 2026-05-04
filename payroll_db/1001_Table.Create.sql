-- payroll_db.employee_salary definition

-- Drop table

-- DROP TABLE payroll_db.employee_salary;

CREATE TABLE payroll_db.employee_salary (
	id bigserial NOT NULL,
	employee_id int8 NULL,
	component_id int8 NULL,
	value numeric(15, 2) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT employee_salary_pkey PRIMARY KEY (id)
);


-- payroll_db.payroll definition

-- Drop table

-- DROP TABLE payroll_db.payroll;

CREATE TABLE payroll_db.payroll (
	id bigserial NOT NULL,
	employee_id int8 NULL,
	"month" int4 NULL,
	"year" int4 NULL,
	gross_salary numeric(15, 2) NULL,
	deductions numeric(15, 2) NULL,
	net_salary numeric(15, 2) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT payroll_pkey PRIMARY KEY (id)
);


-- payroll_db.payroll_detail definition

-- Drop table

-- DROP TABLE payroll_db.payroll_detail;

CREATE TABLE payroll_db.payroll_detail (
	id bigserial NOT NULL,
	payroll_id int8 NULL,
	component_name varchar(100) NULL,
	amount numeric(15, 2) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT payroll_detail_pkey PRIMARY KEY (id)
);


-- payroll_db.pf_detail definition

-- Drop table

-- DROP TABLE payroll_db.pf_detail;

CREATE TABLE payroll_db.pf_detail (
	employee_id int8 NULL,
	uan_number varchar(50) NULL,
	employee_contribution numeric(15, 2) NULL,
	employer_contribution numeric(15, 2) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL
);


-- payroll_db.salary_component definition

-- Drop table

-- DROP TABLE payroll_db.salary_component;

CREATE TABLE payroll_db.salary_component (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	"name" varchar(100) NULL,
	"type" varchar(50) NULL,
	calculation_type varchar(50) NULL,
	value numeric(15, 2) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT salary_component_pkey PRIMARY KEY (id)
);


-- payroll_db.tds_detail definition

-- Drop table

-- DROP TABLE payroll_db.tds_detail;

CREATE TABLE payroll_db.tds_detail (
	employee_id int8 NULL,
	pan_number varchar(20) NULL,
	tax_amount numeric(15, 2) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL
);