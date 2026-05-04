-- timesheet_db.timesheet definition

-- Drop table

-- DROP TABLE timesheet_db.timesheet;

CREATE TABLE timesheet_db.timesheet (
	id bigserial NOT NULL,
	employee_id int8 NULL,
	project_id int8 NULL,
	task_id int8 NULL,
	"date" date NULL,
	hours numeric(5, 2) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT timesheet_pkey PRIMARY KEY (id)
);