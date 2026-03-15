# 🛠️ Sistema de Banco de Dados – Oficina Mecânica

## 📌 Sobre o Projeto

Este projeto apresenta a modelagem e implementação de um **Banco de Dados Relacional para gerenciamento de uma Oficina Mecânica**.

O sistema permite gerenciar:

- Clientes
- Veículos
- Mecânicos
- Ordens de Serviço
- Serviços realizados
- Peças utilizadas

O objetivo do projeto é demonstrar conhecimentos em:

- Modelagem de Banco de Dados
- Modelo ER e EER
- Normalização
- SQL avançado
- Joins
- Queries analíticas

---

# 🧱 Modelagem do Banco de Dados

O banco foi modelado seguindo o **Modelo Entidade Relacionamento (ER)** e posteriormente convertido para **Modelo Lógico Relacional**.

## Principais entidades

| Entidade            | Descrição                 |
| ------------------- | ------------------------- |
| Client              | Clientes da oficina       |
| Vehicle             | Veículos cadastrados      |
| Mechanic            | Mecânicos da oficina      |
| ServiceOrder        | Ordens de serviço         |
| Service             | Serviços disponíveis      |
| Part                | Peças utilizadas          |
| ServiceOrderService | Serviços executados na OS |
| ServiceOrderPart    | Peças utilizadas na OS    |

---

# 🧩 Diagrama EER

O diagrama abaixo representa a estrutura completa do banco de dados.

![EER Diagram](eer-diagram.png)

---

# 🗄️ Estrutura do Banco

### Cliente

```sql
CREATE TABLE client(
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(150)
);
```

### Veículo

```sql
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
```

---

# 📊 Queries SQL

O projeto inclui consultas SQL que demonstram diferentes funcionalidades do banco de dados.

## 🔎 Recuperação simples

```sql
SELECT * FROM client;
```

---

## 🎯 Filtro com WHERE

```sql
SELECT *
FROM vehicle
WHERE brand = 'Honda';
```

---

## 📈 Ordenação com ORDER BY

```sql
SELECT *
FROM service
ORDER BY price DESC;
```

---

## 🧮 Atributo derivado (valor total do serviço)

Exemplo de cálculo do valor total de um serviço executado na ordem de serviço.

```sql
SELECT
s.description,
s.price,
s.price * sos.quantity AS totalService
FROM serviceOrderService sos
JOIN service s
ON sos.idService = s.idService;
```

Neste caso, **totalService** é um **atributo derivado**, pois não está armazenado no banco, sendo calculado dinamicamente.

---

## 🔗 Junção entre tabelas

Listando ordens de serviço e seus respectivos veículos.

```sql
SELECT
v.plate,
so.idServiceOrder,
so.status
FROM vehicle v
JOIN serviceOrder so
ON v.idVehicle = so.idVehicle;
```

---

## 📊 Agrupamento com HAVING

Clientes que possuem mais de um veículo.

```sql
SELECT
c.name,
COUNT(v.idVehicle) AS totalVehicles
FROM client c
JOIN vehicle v
ON c.idClient = v.idClient
GROUP BY c.name
HAVING COUNT(v.idVehicle) > 1;
```

---

# ❓ Perguntas que o banco consegue responder

Este banco de dados permite responder perguntas como:

- Quantos veículos cada cliente possui?
- Quais serviços foram realizados em cada ordem de serviço?
- Quais peças foram utilizadas em cada manutenção?
- Qual o valor total dos serviços executados?
- Quantas ordens de serviço um veículo possui?

---

# 🗂️ Estrutura do Repositório

```
oficina-database
│
├── README.md
├── schema.sql
├── inserts.sql
├── queries.sql
└── eer-diagram.png
```

---

# 🚀 Tecnologias utilizadas

- MySQL
- SQL
- MySQL Workbench
- Modelagem ER

---

# 👨‍💻 Autor

Projeto desenvolvido para prática de **Modelagem e Implementação de Banco de Dados Relacional**.

Caso queira trocar ideias sobre banco de dados ou backend, fique à vontade para entrar em contato.
