CREATE TABLE doctor
(
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name character varying,
    surname character varying,
    proficiency character varying
);

CREATE TABLE nurse
(
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name character varying,
    surname character varying,
    proficiency character varying
);

CREATE TABLE patient
(
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name character varying,
    surname character varying,
    email character varying,
    complaint text
);

CREATE TABLE surgery
(
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nurse_id bigint REFERENCES nurse(id),
    patient_id bigint REFERENCES patient(id),
    doctor_id bigint REFERENCES doctor(id)
);

CREATE TABLE operation
(
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    patient_id bigint REFERENCES patient(id),
    doctor_id bigint REFERENCES doctor(id)
);
