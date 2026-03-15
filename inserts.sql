-- CLIENTES

INSERT INTO client(name,phone,address) VALUES
('João Silva','119999999','Rua A'),
('Maria Souza','119888888','Rua B');

-- VEÍCULOS

INSERT INTO vehicle(plate,model,brand,year,idClient) VALUES
('ABC1234','Civic','Honda',2018,1),
('DEF5678','Gol','Volkswagen',2015,2);

-- MECÂNICOS

INSERT INTO mechanic(name,specialty,phone) VALUES
('Carlos','Motor','119777777'),
('Pedro','Freios','119666666');

-- SERVIÇOS

INSERT INTO service(description,price) VALUES
('Troca de óleo',120),
('Alinhamento',80),
('Revisão completa',300);

-- PEÇAS

INSERT INTO part(name,price) VALUES
('Filtro de óleo',40),
('Pastilha de freio',150);

-- ORDEM DE SERVIÇO

INSERT INTO serviceOrder(issueDate,status,totalValue,idVehicle) VALUES
('2026-03-10','Aberta',0,1),
('2026-03-11','Em andamento',0,2);

-- SERVIÇOS DA OS

INSERT INTO serviceOrderService VALUES
(1,1,1),
(1,2,1),
(2,3,1);

-- PEÇAS DA OS

INSERT INTO serviceOrderPart VALUES
(1,1,1),
(2,2,1);