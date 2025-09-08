CREATE DATABASE petshop_db;
USE petshop_db;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome_cliente VARCHAR(100) NOT NULL,
    cpf_cliente VARCHAR(14) UNIQUE NOT NULL,
    telefone_cliente VARCHAR(15),
    email_cliente VARCHAR(100)
);

CREATE TABLE pets (
    id_pet INT AUTO_INCREMENT PRIMARY KEY,
    nome_pet VARCHAR(100) NOT NULL,
    especie_pet ENUM('cachorro','gato','ave','roedor','reptil','outros') NOT NULL,
    porte_pet ENUM('pequeno','medio','grande') NOT NULL,
    nascimento_pet DATE,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE servicos (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    nome_servico VARCHAR(100) NOT NULL,
    duracao_min_servico INT NOT NULL,
    preco_servico DECIMAL(10, 2) NOT NULL
);

CREATE TABLE agendamentos (
    id_agendamento INT AUTO_INCREMENT PRIMARY KEY,
    data_hora_agendamento DATETIME NOT NULL,
    status_agendamento ENUM('agendado','concluido','cancelado') NOT NULL DEFAULT 'agendado',
    observacoes_agendamento TEXT,
    id_pet INT,
    id_servico INT,
    FOREIGN KEY (id_pet) REFERENCES pets(id_pet),
    FOREIGN KEY (id_servico) REFERENCES servicos(id_servico)
);


INSERT INTO clientes (nome_cliente, cpf_cliente, telefone_cliente, email_cliente) VALUES
('Maria Luiza', '12345678901', '(11)91111-1111', 'ana@example.com'),
('Brino', '98765432100', '(11)92222-2222', 'bruno@example.com'),
('Tiago do pagode', '45678912355', '(11)93333-3333', 'carla@example.com');

INSERT INTO pets (nome_pet, especie_pet, porte_pet, nascimento_pet, id_cliente) VALUES
('Hulk', 'cachorro', 'grande', '2013-01-18', 1),
('xana', 'gato', 'pequeno', '2024-08-25', 2),
('thor', 'cachorro', 'medio', '2020-12-20', 3);

INSERT INTO servicos (nome_servico, duracao_min_servico, preco_servico) VALUES
('Banho', 60, 80.00),
('Tosa', 90, 90.00),
('Vacina', 10, 150.00),
('Consulta', 20, 130.00);

INSERT INTO agendamentos (data_hora_agendamento, status_agendamento, observacoes_agendamento, id_pet, id_servico) VALUES
('2025-09-15 10:00:00', 'agendado', 'Banho', 1, 1),
('2025-09-16 14:30:00', 'agendado', 'Consulta', 2, 4),
('2025-09-17 09:00:00', 'agendado', 'Tosa', 3, 2);