CREATE DATABASE GestionRRHH_UDB;

USE GestionRRHH_UDB;

CREATE TABLE Departamento (
    idDepartamento INT PRIMARY KEY AUTO_INCREMENT,
    nombreDepartamento VARCHAR(50) NOT NULL,
    descripcionDepartamento TEXT
);

CREATE TABLE Cargos (
    idCargo INT PRIMARY KEY AUTO_INCREMENT,
    cargo VARCHAR(50) NOT NULL,
    descripcionCargo TEXT,
    jefatura TINYINT(1) -- Booleano en MySQL
);

CREATE TABLE TipoContratacion (
    idTipoContratacion INT PRIMARY KEY AUTO_INCREMENT,
    tipoContratacion VARCHAR(100) NOT NULL
);

CREATE TABLE Empleados (
    idEmpleado INT PRIMARY KEY AUTO_INCREMENT,
    numeroDui VARCHAR(9) NOT NULL,
    nombrePersona VARCHAR(50) NOT NULL,
    usuario VARCHAR(50),
    numeroTelefono VARCHAR(9),
    correoInstitucional VARCHAR(50),
    fechaNacimiento DATE
);

CREATE TABLE Contrataciones (
    idContratacion INT PRIMARY KEY AUTO_INCREMENT,
    idDepartamento INT,
    idEmpleado INT,
    idCargo INT,
    idTipoContratacion INT,
    fechaContratacion DATE,
    salario DECIMAL(10,2),
    estado TINYINT(1),
    FOREIGN KEY (idDepartamento) REFERENCES Departamento(idDepartamento),
    FOREIGN KEY (idEmpleado) REFERENCES Empleados(idEmpleado),
    FOREIGN KEY (idCargo) REFERENCES Cargos(idCargo),
    FOREIGN KEY (idTipoContratacion) REFERENCES TipoContratacion(idTipoContratacion)
);