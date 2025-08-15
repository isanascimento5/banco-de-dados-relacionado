CREATE DATABASE senai;
USE senai

CREATE TABLE Alunos(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR(255),
);


CREATE TABLE Professores(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR(255),
salario FLOAT 
);


CREATE TABLE Cursos(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR(255),
carga_horaria INT,
id_Professor INT
FOREIGN KEY (id_Professor) REFERENCES Professores(id),
);


CREATE TABLE Matriculas(
id INT PRIMARY KEY IDENTITY(1,1),
id_Alunos INT,
id_Cursos INT,
FOREIGN KEY (id_Alunos) REFERENCES Alunos(id),
FOREIGN KEY (id_Cursos) REFERENCES Cursos(id),
);

SELECT *FROM Matriculas;
