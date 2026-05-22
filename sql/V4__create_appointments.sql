CREATE TABLE consultas (
    id SERIAL PRIMARY KEY,

    paciente_id INT NOT NULL,
    medico_id INT NOT NULL,

    data_consulta TIMESTAMP NOT NULL,

    CONSTRAINT fk_consulta_paciente
        FOREIGN KEY (paciente_id)
        REFERENCES pacientes(id),

    CONSTRAINT fk_consulta_medico
        FOREIGN KEY (medico_id)
        REFERENCES medicos(id)
);