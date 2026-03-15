DROP DATABASE IF EXISTS oficina;
CREATE DATABASE oficina;
USE oficina;

-- ====================
-- CLIENTES
-- ====================

CREATE TABLE client(
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(150)
);

-- ====================
-- VEÍCULOS
-- ====================

CREATE TABLE vehicle(
    idVehicle INT AUTO_INCREMENT PRIMARY KEY,
    plate VARCHAR(10) UNIQUE,
    model VARCHAR(50),
    brand VARCHAR(50),
    year INT,
    idClient INT,
    
    FOREIGN KEY(idClient)
    REFERENCES client(idClient)
);

-- ====================
-- MECÂNICOS
-- ====================

CREATE TABLE mechanic(
    idMechanic INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    specialty VARCHAR(100),
    phone VARCHAR(15)
);

-- ====================
-- ORDEM DE SERVIÇO
-- ====================

CREATE TABLE serviceOrder(
    idServiceOrder INT AUTO_INCREMENT PRIMARY KEY,
    issueDate DATE,
    status ENUM(
        'Aberta',
        'Em andamento',
        'Concluida'
    ),
    totalValue DECIMAL(10,2),
    idVehicle INT,
    
    FOREIGN KEY(idVehicle)
    REFERENCES vehicle(idVehicle)
);

-- ====================
-- SERVIÇOS
-- ====================

CREATE TABLE service(
    idService INT AUTO_INCREMENT PRIMARY KEY,
    description VARCHAR(150),
    price DECIMAL(10,2)
);

-- ====================
-- PEÇAS
-- ====================

CREATE TABLE part(
    idPart INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2)
);

-- ====================
-- SERVIÇOS DA OS
-- ====================

CREATE TABLE serviceOrderService(
    idServiceOrder INT,
    idService INT,
    quantity INT,
    
    PRIMARY KEY(idServiceOrder,idService),
    
    FOREIGN KEY(idServiceOrder)
    REFERENCES serviceOrder(idServiceOrder),
    
    FOREIGN KEY(idService)
    REFERENCES service(idService)
);

-- ====================
-- PEÇAS DA OS
-- ====================

CREATE TABLE serviceOrderPart(
    idServiceOrder INT,
    idPart INT,
    quantity INT,
    
    PRIMARY KEY(idServiceOrder,idPart),
    
    FOREIGN KEY(idServiceOrder)
    REFERENCES serviceOrder(idServiceOrder),
    
    FOREIGN KEY(idPart)
    REFERENCES part(idPart)
);