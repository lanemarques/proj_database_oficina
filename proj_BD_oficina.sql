-- drop database oficina_veiculo_bom;
-- create database oficina_veiculo_bom;
-- use oficina_veiculo_bom;

-- ==========================================================
-- SCRIPT COMPLETO - BANCO DE DADOS OFICINA
-- ==========================================================

-- ======================================
-- 1. CRIAÇÃO DE TABELAS
-- ======================================
create table clients(
	idClient int auto_increment primary key,
    name_Complete varchar(80) not null,
    phone char(11),
    address varchar(255)    
);

create table vehicles(
	idVehicle int auto_increment primary key,
    idClient int not null,
    plate varchar(10) not null,
    model varchar(50),
    foreign key (idClient) references clients(idClient)
);

create table mechanics(
	idMechanic int auto_increment primary key,
    Pname varchar(80) not null,
    specialty varchar(50)
);

create table serviceTypes(
	idService int auto_increment primary key,
    svDescription varchar(100) not null,
    svValue decimal(10,2) not null
 );   
 
 create table budgets(
	idBudget int auto_increment primary key,
    idVehicle int not null,
    idMechanic int,
    budgetDate date not null,
    bStatus enum('Pendente','Aprovado','Cancelado') default 'Pendente',
    foreign key (idVehicle) references vehicles(idVehicle),
    foreign key (idMechanic) references mechanics(idMechanic)
);   

create table budgetServices(
	idBudget int,
    idService int,
    quantity int not null,
    primary key (idBudget, idService),
    foreign key (idBudget) references budgets(idBudget),
    foreign key (idService) references serviceTypes(idService)
);

create table payments(
	idPayment int auto_increment primary key,
    idBudget int,
    paymentStatus enum('Pendente', 'Pago', 'Atrasado') default 'Pendente',
    paymentDate date,
    paymentValue decimal(10,2) not null,
    foreign key (idBudget) references budgets(idBudget)
);
    
-- ======================================
-- 2. INSERÇÃO DE DADOS
-- ======================================
-- Clientes
insert into clients(name_Complete, phone, address) 
	values	('Evelyn Marques', '11987654321', 'Rua das Flores, 123, SP'),
			('Ana Clara Silva', '11987654321', 'Rua das Amoras, 123 - São Paulo, SP'),
			('Bruno Henrique Souza', '11976543210', 'Avenida Brasil, 456 - Rio de Janeiro, RJ'),
			('Carlos Eduardo Oliveira', '21987654321', 'Rua da Paz, 78 - Belo Horizonte, MG'),
			('Daniela Pereira Lima', '21976543210', 'Rua das Acácias, 910 - Porto Alegre, RS'),
			('Eduardo Costa Martins', '31987654321', 'Avenida Paraná, 56 - Curitiba, PR'),
			('Fernanda Almeida Rocha', '31976543210', 'Rua dos Pinheiros, 321 - Salvador, BA'),
			('Gabriel Ribeiro Santos', '41987654321', 'Avenida Ceará, 88 - Fortaleza, CE'),
			('Helena Carvalho Gomes', '41976543210', 'Rua do Sol, 654 - Recife, PE'),
			('Igor Gomes Fernandes', '51987654321', 'Avenida Brasília, 12 - Brasília, DF'),
			('Juliana Martins Dias', '51976543210', 'Rua Goiás, 999 - Goiânia, GO');

-- Veículos
insert into vehicles(idClient, plate, model) 
	values	(1, 'ABC1234', 'Toyota Corolla'),
			(2, 'ABC1002', 'Corolla'),
			(3, 'ABC1003', 'Onix'),
			(4, 'ABC1004', 'HB20'),
			(5, 'ABC1005', 'Gol'),
			(6, 'ABC1006', 'Palio'),
			(7, 'ABC1007', 'Fiesta'),
			(8, 'ABC1008', 'Cruze'),
			(9, 'ABC1009', 'Renegade'),
			(10, 'ABC1010', 'Compass'),
            (11, 'ABC1011', 'Brasilia');

-- Mecânicos
insert into mechanics(Pname, specialty) 
	values	('João Silva', 'Motor'),
			('Ricardo Santos', 'Elétrica'),     
			('João Pereira', 'Motor'),
			('Carlos Souza', 'Suspensão'),
			('Marcos Oliveira', 'Freios'),
			('Ricardo Alves', 'Elétrica'),
			('Fernando Lima', 'Injeção Eletrônica'),
			('Paulo Santos', 'Transmissão'),
			('Lucas Ferreira', 'Ar Condicionado'),
			('André Rodrigues', 'Diagnóstico'),
			('Bruno Costa', 'Alinhamento'),
			('Diego Martins', 'Balanceamento');

-- Tipos de serviço
insert into serviceTypes(svDescription, svValue) 
	values	('Troca de óleo', 150.00),
			('Alinhamento e balanceamento', 120.00),
			('Revisão de freios', 200.00),
			('Troca de bateria', 180.00),
			('Troca de pneus', 400.00),
			('Troca de filtro de óleo', 30.00),
			('Troca de filtro de ar', 25.00),
			('Alinhamento', 70.00),
			('Balanceamento', 60.00),
			('Revisão básica', 150.00),
			('Revisão completa', 350.00),
			('Troca de pastilha de freio', 120.00),
			('Troca de disco de freio', 180.00),
			('Troca de amortecedor', 200.00),
			('Diagnóstico eletrônico', 100.00),
			('Limpeza de bicos injetores', 150.00),
			('Troca de velas', 90.00),
			('Troca de correia dentada', 300.00),
			('Troca de embreagem', 600.00),
			('Manutenção de ar condicionado', 200.00),
			('Carga de gás ar condicionado', 150.00),
			('Troca de radiador', 250.00),
			('Troca de bomba de combustível', 220.00),
			('Troca de óleo de câmbio', 180.00),
			('Troca de fluido de freio', 90.00),
			('Troca de fluido de direção', 85.00),
			('Troca de sensor', 130.00),
			('Reparo elétrico', 200.00),
			('Revisão de suspensão', 180.00),
			('Troca de terminal de direção', 140.00);        

 -- Orçamentos
insert into budgets(idVehicle, idMechanic, budgetDate, bStatus) 
	values	(1, 1, '2026-04-01', 'Aprovado'),
			(2, 3, '2026-01-02', 'Aprovado'),
			(3, 7, '2026-01-02', 'Aprovado'),
            (4, 5, '2026-02-10', 'Aprovado'),
            (5, 1, '2026-02-25', 'Aprovado'),
            (5, 10, '2026-02-26', 'Pendente'),
            (6, 8, '2026-02-27', 'Aprovado'),
            (7, 10, '2026-03-03', 'Pendente'),
            (8, 1, '2026-03-04', 'Cancelado'),
            (9, 9, '2026-03-05', 'Cancelado'),
            (10, 6, '2026-03-05', 'Aprovado'),
            (11, 2, '2026-03-21', 'Aprovado');

-- Serviços por orçamento    
insert into budgetServices(idBudget, idService, quantity) 
	values (1, 1, 1),  -- Troca de óleo
			(1, 2, 1),  -- Alinhamento e balanceamento
			(1, 3, 1),  -- Revisão de freios
			(2, 11, 1),
			(2, 28, 1),
            (3, 27, 2),
            (3, 21, 1),
            (3, 19, 1),
            (3, 23, 1),
            (4, 12, 4),
            (4, 9, 1),
            (4, 13, 4),
            (4, 15, 1),
            (5, 16, 1),
            (5, 20, 1),
            (5, 22, 1),
            (5, 2, 1),
            (6, 4, 1),
            (7, 1, 1),
            (7, 5, 1),
            (7, 3, 1),
            (7, 15, 1),
            (8, 17, 3),
            (8, 18, 1),
            (9, 14, 1),
            (10, 11, 1),
            (11, 9, 1);

-- Pagamentos
insert into payments(idBudget, paymentStatus, paymentDate, paymentValue) 
	values	(1, 'Pago', '2026-04-10', 470.00),
			(2, 'Pago', '2026-03-10', 550.00),
			(3,'Atrasado', '2026-03-03', 350.00),
			(4, 'Pago', '2026-03-10', 1.100),
			(5, 'Pago', '2026-03-10', 350.00),
            (6, 'Pendente', '2026-03-10', 180.00),
            (7, 'Pago', '2026-03-07', 400.00),
            (8, 'Pago', '2026-02-10', 390.00),
            (9, 'Pago', '2026-01-08', 350.00),
            (10, 'Pago', '2026-01-25', 600.00),
            (11, 'Pago', '2026-02-12', 470.00);                

-- ======================================
-- 3 - CONSULTAS DE EXEMPLO
-- ======================================
-- Total por orçamento
select b.idBudget, c.name_Complete as Cliente, 
	v.model as Veículo, m.Pname as Mecânico, b.bStatus, 
    SUM(bs.quantity * s.svValue) as Valor_Total_Orcamento
from budgets b
join vehicles v on b.idVehicle = v.idVehicle
join clients c on v.idClient = c.idClient
join mechanics m on b.idMechanic = m.idMechanic
join budgetServices bs on b.idBudget = bs.idBudget
join serviceTypes s on bs.idService = s.idService
where b.idBudget > 1
group by b.idBudget, c.name_Complete, v.model, m.Pname, b.bStatus
order by Valor_Total_Orcamento desc;

-- Total gasto por cliente
select c.name_Complete AS Cliente, SUM(bs.quantity * s.svValue) as Total_Gasto
from clients c
join vehicles v on c.idClient = v.idClient
join budgets b on v.idVehicle = b.idVehicle
join budgetServices bs on b.idBudget = bs.idBudget
join serviceTypes s on bs.idService = s.idService
group by c.idClient
order by Total_Gasto desc;

-- Mostrar orçamento detalhado de um cliente específico
select c.name_Complete AS Cliente, v.model AS Veiculo, m.Pname AS Mecanico, b.bStatus AS Status_Orcamento,
		s.svDescription AS Servico, bs.quantity AS Quantidade, s.svValue AS Valor_Unitario, (bs.quantity * s.svValue) AS Valor_Total_Servico
from clients c
join vehicles v on c.idClient = v.idClient
join budgets b on v.idVehicle = b.idVehicle
join mechanics m on b.idMechanic = m.idMechanic
join budgetServices bs on b.idBudget = bs.idBudget
join serviceTypes s on bs.idService = s.idService
where c.name_Complete = 'Evelyn Marques'
order by b.budgetDate, s.svDescription;

-- Orçamentos pendentes com valor total estimado
select b.idBudget, c.name_Complete AS Cliente, v.model as Veiculo, SUM(bs.quantity * s.svValue) as Valor_Total_Orcamento
from budgets b
join vehicles v on b.idVehicle = v.idVehicle
join clients c on v.idClient = c.idClient
join budgetServices bs on b.idBudget = bs.idBudget
join serviceTypes s on bs.idService = s.idService
where b.bStatus = 'Pendente'
group by b.idBudget
HAVING SUM(bs.quantity * s.svValue) > 0
ORDER BY Valor_Total_Orcamento desc;

-- Mecânicos com maior número de serviços realizados
select m.Pname as Mecanico, COUNT(bs.idService) as Total_Servicos, SUM(bs.quantity * s.svValue) as Valor_Total
from mechanics m
join budgets b on m.idMechanic = b.idMechanic
join budgetServices bs on b.idBudget = bs.idBudget
join serviceTypes s on bs.idService = s.idService
where b.bStatus = 'Aprovado'
group by m.idMechanic
order by Valor_Total desc;

-- Clientes com pagamentos atrasados
select c.name_Complete as Cliente, b.idBudget, p.paymentStatus, p.paymentValue
from payments p
join budgets b on p.idBudget = b.idBudget
join vehicles v on b.idVehicle = v.idVehicle
join clients c on v.idClient = c.idClient
where p.paymentStatus = 'Atrasado'
order by p.paymentValue desc;

-- Qual orçamento foi o mais caro e a quem pertence limitando a 3 primeiros clientes
select b.idBudget, c.name_Complete as Cliente, v.model as Veículo, SUM(bs.quantity * s.svValue) as Valor_Total_Orcamento
from budgets b
join vehicles v on b.idVehicle = v.idVehicle
join clients c on v.idClient = c.idClient
join budgetServices bs on b.idBudget = bs.idBudget
join serviceTypes s on bs.idService = s.idService
group by b.idBudget, c.name_Complete, v.model
order by Valor_Total_Orcamento desc
limit 3;

-- Total gasto por cliente no mês de março de 2026
select c.name_Complete as Cliente, SUM(bs.quantity * s.svValue) as Total_Gasto_Marco
from clients c
join vehicles v on c.idClient = v.idClient
join budgets b on v.idVehicle = b.idVehicle
join budgetServices bs on b.idBudget = bs.idBudget
join serviceTypes s on bs.idService = s.idService
where b.budgetDate between '2026-03-01' and '2026-03-31'
group by c.idClient
order by Total_Gasto_Marco desc;
