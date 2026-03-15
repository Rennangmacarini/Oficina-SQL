-- Recuperação simples
SELECT * FROM client;

-- Filtro com WHERE
SELECT *
FROM vehicle
WHERE brand = 'Honda';

-- Ordenação com ORDER BY
SELECT *
FROM service
ORDER BY price DESC;

-- Atributo derivado (valor total do serviço)
SELECT
s.description,
s.price,
s.price * sos.quantity AS totalService
FROM serviceOrderService sos
JOIN service s
ON sos.idService = s.idService;

-- Quantidade de veículos por cliente
SELECT
c.name,
COUNT(v.idVehicle) AS totalVehicles
FROM client c
JOIN vehicle v
ON c.idClient = v.idClient
GROUP BY c.name;

-- Clientes com mais de um veículo
SELECT
c.name,
COUNT(v.idVehicle) AS total
FROM client c
JOIN vehicle v
ON c.idClient = v.idClient
GROUP BY c.name
HAVING COUNT(v.idVehicle) > 1;

-- Ordens de serviço por veículo
SELECT
v.plate,
so.idServiceOrder,
so.status
FROM vehicle v
JOIN serviceOrder so
ON v.idVehicle = so.idVehicle;

-- Serviços realizados em cada OS
SELECT
so.idServiceOrder,
s.description
FROM serviceOrderService sos
JOIN service s
ON sos.idService = s.idService
JOIN serviceOrder so
ON sos.idServiceOrder = so.idServiceOrder;