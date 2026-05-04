-- leave_db.leave_balance definition

-- Drop table

-- DROP TABLE leave_db.leave_balance;

CREATE TABLE leave_db.leave_balance (
	id bigserial NOT NULL,
	employee_id int8 NULL,
	leave_type_id int8 NULL,
	balance int4 NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT leave_balance_pkey PRIMARY KEY (id)
);


-- leave_db.leave_request definition

-- Drop table

-- DROP TABLE leave_db.leave_request;

CREATE TABLE leave_db.leave_request (
	id bigserial NOT NULL,
	employee_id int8 NULL,
	start_date date NULL,
	end_date date NULL,
	approved_by int8 NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT leave_request_pkey PRIMARY KEY (id)
);


-- leave_db.leave_type definition

-- Drop table

-- DROP TABLE leave_db.leave_type;

CREATE TABLE leave_db.leave_type (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	"name" varchar(100) NULL,
	max_days int4 NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT leave_type_pkey PRIMARY KEY (id)
);