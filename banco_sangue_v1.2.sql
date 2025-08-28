
DROP DATABASE IF EXISTS BancoSangue;
CREATE DATABASE BancoSangue;
USE BancoSangue;

CREATE TABLE Pessoa (
    idPessoa INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    telefone VARCHAR(15)
);

CREATE TABLE Profissional (
    idProfissional INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    cargo VARCHAR(50) NOT NULL
);

CREATE TABLE Doacao (
    idDoacao INT AUTO_INCREMENT PRIMARY KEY,
    idPessoa INT NOT NULL,
    idProfissional INT NOT NULL,
    dataDoacao DATE NOT NULL,
    FOREIGN KEY (idPessoa) REFERENCES Pessoa(idPessoa),
    FOREIGN KEY (idProfissional) REFERENCES Profissional(idProfissional)
);

CREATE TABLE BolsaSangue (
    idBolsa INT AUTO_INCREMENT PRIMARY KEY,
    idDoacao INT NOT NULL,
    tipoSanguineo ENUM('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-') NOT NULL,
    volume_ml INT NOT NULL,
    validade DATE NOT NULL,
    FOREIGN KEY (idDoacao) REFERENCES Doacao(idDoacao)
);

CREATE TABLE Transfusao (
    idTransfusao INT AUTO_INCREMENT PRIMARY KEY,
    idPessoa INT NOT NULL,
    idBolsa INT NOT NULL,
    idProfissional INT NOT NULL,
    dataTransfusao DATE NOT NULL,
    FOREIGN KEY (idPessoa) REFERENCES Pessoa(idPessoa),
    FOREIGN KEY (idBolsa) REFERENCES BolsaSangue(idBolsa),
    FOREIGN KEY (idProfissional) REFERENCES Profissional(idProfissional)
);

CREATE TABLE Doenca (
    idDoenca INT AUTO_INCREMENT PRIMARY KEY,
    nomeDoenca VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Doenca_Pessoa (
    idPessoa INT NOT NULL,
    idDoenca INT NOT NULL,
    dataDiagnostico DATE,
    observacoes TEXT,
    PRIMARY KEY (idPessoa, idDoenca),
    FOREIGN KEY (idPessoa) REFERENCES Pessoa(idPessoa),
    FOREIGN KEY (idDoenca) REFERENCES Doenca(idDoenca)
);

INSERT INTO Pessoa (nome, cpf, telefone) VALUES
('João Silva', '12345678901', '11987654321'),
('Maria Oliveira', '23456789012', '11976543210'),
('Pedro Santos', '34567890123', '11965432109'),
('Ana Souza', '45678901234', '11954321098'),
('Carlos Pereira', '56789012345', '11943210987'),
('Fernanda Lima', '67890123456', '11932109876'),
('Lucas Almeida', '78901234567', '11921098765'),
('Juliana Costa', '89012345678', '11910987654'),
('Rafael Gomes', '90123456789', '11909876543'),
('Beatriz Rocha', '01234567890', '11998765432');

INSERT INTO Profissional (nome, cpf, telefone, cargo) VALUES
('Dr. André Martins', '11122233344', '11987651234', 'Médico'),
('Enf. Carla Nunes', '22233344455', '11976542345', 'Enfermeira'),
('Tec. Paulo Mendes', '33344455566', '11965433456', 'Técnico de Enfermagem'),
('Dra. Luiza Ribeiro', '44455566677', '11954324567', 'Médica'),
('Enf. Bruno Carvalho', '55566677788', '11943215678', 'Enfermeiro');

INSERT INTO Doacao (idPessoa, idProfissional, dataDoacao) VALUES
(1, 1, '2023-01-10'),
(2, 2, '2023-02-15'),
(3, 3, '2023-03-20');

INSERT INTO BolsaSangue (idDoacao, tipoSanguineo, volume_ml, validade) VALUES
(1, 'A+', 450, '2023-04-10'),
(2, 'O-', 500, '2023-05-15'),
(3, 'B+', 470, '2023-06-20');

INSERT INTO Transfusao (idPessoa, idBolsa, idProfissional, dataTransfusao) VALUES
(4, 1, 4, '2023-04-15'),
(5, 2, 5, '2023-05-20');

INSERT INTO Doenca (nomeDoenca) VALUES
('Hipertensão'),
('Diabetes Tipo 2'),
('Hepatite B'),
('HIV'),
('Anemia'),
('Doença de Chagas'),
('Covid-19'),
('Tuberculose'),
('Asma'),
('Câncer');

INSERT INTO Doenca_Pessoa (idPessoa, idDoenca, dataDiagnostico, observacoes) VALUES
(1, 1, '2020-05-10', 'Paciente faz uso de medicação para pressão'),
(2, 2, '2019-03-15', 'Controle por dieta e medicamentos'),
(3, 5, '2021-07-20', 'Anemia ferropriva, em acompanhamento'),
(4, 3, '2018-01-25', 'Histórico de hepatite tratada'),
(5, 7, '2021-12-01', 'Infecção leve, já recuperado'),
(6, 9, '2017-09-12', 'Asma crônica, usa bombinha regularmente'),
(7, 4, '2016-11-30', 'HIV positivo, tratamento contínuo'),
(8, 10, '2022-08-22', 'Câncer em remissão'),
(9, 6, '2015-04-18', 'Doença de Chagas confirmada por exame'),
(10, 1, '2023-02-11', 'Hipertensão controlada');

SELECT 
    p.nome AS NomePessoa,
    d.nomeDoenca AS NomeDoenca
FROM Pessoa p
JOIN Doenca_Pessoa dp ON p.idPessoa = dp.idPessoa
JOIN Doenca d ON dp.idDoenca = d.idDoenca
ORDER BY p.nome;
