CREATE TABLE clinica(
    tutor_id INT,
    FOREIGN KEY (tutor_id) REFERENCES tutor(id),
    consultas_id INT,
    FOREIGN KEY (consultas_id) REFERENCES consultas(id)
);
CREATE TABLE tutor (
    id serial PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    numero INT (12),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    email VARCHAR(30)
);

CREATE TABLE exames (
    id serial PRIMARY KEY,
    id_procedimento INT,
    FOREIGN KEY (id_procedimento) REFERENCES procedimento(id)

);

CREATE TABLE procedimento(
    id serial PRIMARY KEY,
    id_exame INT,
    FOREIGN KEY(id_exame) REFERENCES exames(id),
    id_consultas INT,
    FOREIGN KEY (id_consultas) REFERENCES consultas(id)
);


CREATE TABLE animais (
    id serial PRIMARY KEY,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    nome VARCHAR(100),
    tutor_id INT,
    FOREIGN KEY (tutor_id) REFERENCES tutor(id)
);


CREATE TABLE consultas(
    id serial PRIMARY KEY,
    data_consulta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    animal_id INT,
    FOREIGN KEY (animal_id) REFERENCES animais(id)
);

CREATE TABLE historicoConsultas(
    id serial PRIMARY key,
    animal_id INT,
    FOREIGN KEY (animal_id) REFERENCES animais(id),
    consultas_id INT,
    FOREIGN KEY (consultas_id) REFERENCES consultas(id)
);

CREATE TABLE fichaMedica (
    id serial PRIMARY KEY,
    animal_id INT,
    FOREIGN KEY (animal_id) REFERENCES animais(id),
    historico_id INT,
    FOREIGN KEY (historico_id) REFERENCES historicoConsultas(id),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP NOT NULL
)



