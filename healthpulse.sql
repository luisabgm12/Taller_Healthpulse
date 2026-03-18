CREATE TABLE pacientes (
    id_paciente SERIAL,
    cedula VARCHAR(20),
    nombre_completo VARCHAR(120),
    fecha_nacimiento DATE,
    tipo_sangre VARCHAR(5),

    CONSTRAINT pk_pacientes PRIMARY KEY (id_paciente),
    CONSTRAINT uq_pacientes_cedula UNIQUE (cedula),
    CONSTRAINT ck_pacientes_tipo_sangre CHECK (
        tipo_sangre IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')
    )
);

CREATE TABLE medicos (
    id_medico SERIAL,
    nombre_completo VARCHAR(120),
    tarjeta_profesional VARCHAR(50),
    especialidad VARCHAR(100),

    CONSTRAINT pk_medicos PRIMARY KEY (id_medico),
    CONSTRAINT uq_medicos_tarjeta UNIQUE (tarjeta_profesional)
);

CREATE TABLE citas_medicas (
    id_cita SERIAL,
    id_paciente INT,
    id_medico INT,
    fecha_hora TIMESTAMP,
    motivo_consulta VARCHAR(255),

    CONSTRAINT pk_citas_medicas PRIMARY KEY (id_cita),

    CONSTRAINT fk_citas_paciente FOREIGN KEY (id_paciente)
        REFERENCES pacientes (id_paciente)
        ON DELETE RESTRICT,

    CONSTRAINT fk_citas_medico FOREIGN KEY (id_medico)
        REFERENCES medicos (id_medico)
        ON DELETE RESTRICT
);

CREATE TABLE historias_clinicas (
    id_historia SERIAL,
    id_cita INT,
    diagnostico TEXT,
    tratamiento TEXT,

    CONSTRAINT pk_historias_clinicas PRIMARY KEY (id_historia),
    CONSTRAINT uq_historias_id_cita UNIQUE (id_cita),

    CONSTRAINT fk_historias_cita FOREIGN KEY (id_cita)
        REFERENCES citas_medicas (id_cita)
        ON DELETE RESTRICT
);

CREATE TABLE monitoreo_signos_vitales (
    id_monitoreo SERIAL,
    id_paciente INT,
    frecuencia_cardiaca INT,
    temperatura DECIMAL(4,2),
    fecha_hora_lectura TIMESTAMP,

    CONSTRAINT pk_monitoreo_signos PRIMARY KEY (id_monitoreo),

    CONSTRAINT fk_monitoreo_paciente FOREIGN KEY (id_paciente)
        REFERENCES pacientes (id_paciente)
        ON DELETE RESTRICT,

    CONSTRAINT ck_monitoreo_frecuencia CHECK (frecuencia_cardiaca > 0),

    CONSTRAINT ck_monitoreo_temperatura CHECK (
        temperatura >= 30 AND temperatura <= 45
    )
);

INSERT INTO pacientes (cedula, nombre_completo, fecha_nacimiento, tipo_sangre)
VALUES ('1023456789', 'Laura Gómez', '1998-04-12', 'O+');

SELECT * FROM pacientes;

INSERT INTO medicos (nombre_completo, tarjeta_profesional, especialidad)
VALUES ('Carlos Ramírez', 'MP-458921', 'Medicina General');

SELECT * FROM medicos;

INSERT INTO citas_medicas (id_paciente, id_medico, fecha_hora, motivo_consulta)
VALUES (1, 1, '2026-03-20 09:30:00', 'Control general');

SELECT * FROM citas_medicas;

INSERT INTO historias_clinicas (id_cita, diagnostico, tratamiento)
VALUES (1, 'Paciente estable, sin signos de alarma.', 'Seguimiento en 6 meses');

SELECT * FROM historias_clinicas;

INSERT INTO monitoreo_signos_vitales (id_paciente, frecuencia_cardiaca, temperatura, fecha_hora_lectura)
VALUES (1, 78, 36.7, '2026-03-20 09:40:00');

SELECT * FROM monitoreo_signos_vitales;
