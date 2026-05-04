-- finance_db.expense definition

-- Drop table

-- DROP TABLE finance_db.expense;

CREATE TABLE finance_db.expense (
	id bigserial NOT NULL,
	employee_id int8 NULL,
	amount numeric(15, 2) NULL,
	category varchar(100) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT expense_pkey PRIMARY KEY (id)
);


-- finance_db.reimbursement definition

-- Drop table

-- DROP TABLE finance_db.reimbursement;

CREATE TABLE finance_db.reimbursement (
	id bigserial NOT NULL,
	expense_id int8 NULL,
	paid_amount numeric(15, 2) NULL,
	created_by int8 NULL,
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL,
	modified_by int8 NULL,
	modified_at timestamp NULL,
	status varchar(20) DEFAULT 'ACTIVE'::character varying NULL,
	CONSTRAINT reimbursement_pkey PRIMARY KEY (id)
);