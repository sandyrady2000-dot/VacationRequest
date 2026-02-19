ALTER TABLE vacation
DROP
CONSTRAINT fk6qrwq18c5kq468gvsmwm43cgp;

ALTER TABLE employee
DROP
CONSTRAINT fk_employee_user;

ALTER TABLE manager_assignments
DROP
CONSTRAINT fk_manager_assign_employee;

ALTER TABLE manager_assignments
DROP
CONSTRAINT fk_manager_assign_manager;

ALTER TABLE users
    ADD role_id BIGINT;

ALTER TABLE users
    ALTER COLUMN role_id SET NOT NULL;

ALTER TABLE users
    ADD CONSTRAINT FK_USERS_ON_ROLE FOREIGN KEY (role_id) REFERENCES roles (id);

DROP TABLE employee CASCADE;

DROP TABLE manager_assignments CASCADE;

DROP TABLE vacation CASCADE;