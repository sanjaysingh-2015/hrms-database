-- attendance_db.attendance definition

-- Drop table

-- DROP TABLE attendance_db.attendance;

CREATE TABLE attendance_db.attendance (
	id bigserial NOT NULL,
	employee_id int8 NULL,
	tenant_id int8 NULL,
	attendance_date date NULL,
	check_in timestamp NULL,
	check_out timestamp NULL,
	working_hours numeric(5, 2) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	work_mode_id int8 NULL,
	"location" varchar(255) NULL,
	is_half_day bool DEFAULT false NULL,
	CONSTRAINT attendance_pkey PRIMARY KEY (id)
);


-- attendance_db.shift definition

-- Drop table

-- DROP TABLE attendance_db.shift;

CREATE TABLE attendance_db.shift (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	"name" varchar(100) NULL,
	start_time time NULL,
	end_time time NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT shift_pkey PRIMARY KEY (id)
);


-- attendance_db.work_mode definition

-- Drop table

-- DROP TABLE attendance_db.work_mode;

CREATE TABLE attendance_db.work_mode (
	id bigserial NOT NULL,
	tenant_id int8 NULL,
	mode_name varchar(50) NULL,
	description varchar(255) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT work_mode_pkey PRIMARY KEY (id)
);