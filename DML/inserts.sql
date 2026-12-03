
use cryptosight;


-- uf
INSERT INTO uf (nome, sigla) VALUES
('Acre', 'AC'),
('Alagoas', 'AL'),
('Amapá', 'AP'),
('Amazonas', 'AM'),
('Bahia', 'BA'),
('Ceará', 'CE'),
('Distrito Federal', 'DF'),
('Espírito Santo', 'ES'),
('Goiás', 'GO'),
('Maranhão', 'MA'),
('Mato Grosso', 'MT'),
('Mato Grosso do Sul', 'MS'),
('Minas Gerais', 'MG'),
('Pará', 'PA'),
('Paraíba', 'PB'),
('Paraná', 'PR'),
('Pernambuco', 'PE'),
('Piauí', 'PI'),
('Rio de Janeiro', 'RJ'),
('Rio Grande do Norte', 'RN'),
('Rio Grande do Sul', 'RS'),
('Rondônia', 'RO'),
('Roraima', 'RR'),
('Santa Catarina', 'SC'),
('São Paulo', 'SP'),
('Sergipe', 'SE'),
('Tocantins', 'TO');

-- cripto
insert into criptomoeda (nome, simbolo) values
('Bitcoin', 'BTC'),
('Ethereum', 'ETH'),
('Litecoin', 'LTC'),
('Dogecoin', 'DOGE'),
('Monero', 'XMR'),
('Ravencoin', 'RVN'),
('Ethereum Classic', 'ETC'),
('Zcash', 'ZEC'),
('Kaspa', 'KAS'),
('Ergo', 'ERG');

-- empresa
insert into empresa
(razao_social, senha, telefone, email, nome_fantasia, cnpj, token_jira , url_jira)
values
('cryptosight LTDA', 'Urubu100', '11970832023', 'cryptosightt@gmail.com', 'CryptoSight', '12345678910110' , 'ATATT3xFfGF06bgC6jcozCc4o6YswoL4-sC0lOhB1XrMuvY-8d7lBdd2vqGDL7g08HoSEsYnXy-QNO5LRGZaxjQWs15QSKh2ipaVjY8rb2mCWXSV8wASMOZC1SWvurofs7NGhrgrcvOxR7HTUBlzqSpj_9g-feDDMrWbw_JYDkCyuDCy9LspX6A=008770F0' , 'https://cryptosightt.atlassian.net');

select * from empresa;

-- endereco
insert into endereco
(cep, id_uf, cidade, bairro, logradouro, numero, complemento, sede)
values
('06700000', 25, 'Cotia', 'Centro', 'Rua Geral',
 '100', 'Sede CryptoSight', 1);

update empresa
set id_endereco = 1
where id = 1;

select * from endereco;

-- farms
insert into farm values
(1, 'Farm A', 1, null, 1000.0, 10, default, default),
(2, 'Farm B', 1, null, 1500.0, 15, default, default);

select * from farm;

-- personas
insert into usuario
(id, nome, cargo, cpf, email, senha, id_empresa)
values
(1, 'Jeff Smith', 'Administrador', '00000000001',
 'jeff@cryptosight.com', 'Urubu100', 1),

(2, 'Luiz Oliveira', 'Tecnico', '00000000002',
 'luiz@cryptosight.com', 'Urubu100', 1),

(3, 'Clara Reis', 'AnalistaNOC', '00000000003',
 'clara@cryptosight.com', 'Urubu100', 1);

select * from usuario;


insert into usuario_farm (id_usuario, id_farm) values
(1, 1),
(1, 2),
(2, 1),
(2, 2),
(3, 1),
(3, 2);

select * from usuario_farm;

-- sessoes
insert into sessao values
(1, 'corredor A', 'lado esquerdo da entrada', 1, default, default),
(2, 'corredor B', 'lado direito da entrada', 1, default, default),
(3, 'corredor A', 'lado esquerdo da entrada', 2, default, default),
(4, 'corredor B', 'lado direito da entrada', 2, default, default);

select * from sessao;

-- rigs
insert into maquina values
-- Farm 1 / Sessão 1
(1, '9c:c7:d3:fe:61:5e', 'Asic-crypto', 'cryptosight', 'asic miner', 1, default, default),
(2, '9c:c7:d3:74:4d:a1', 'Asic-crypto', 'cryptosight', 'asic miner', 1, default, default),
(3, '14:13:33:89:5d:4b', 'Asic-crypto', 'cryptosight', 'asic miner', 1, default, default),

-- Farm 1 / Sessão 2
(4, '08:f9:7e:7f:a6:69', 'Asic-crypto', 'cryptosight', 'asic miner', 2, default, default),
(5, '34:68:95:df:a0:09', 'Asic-crypto', 'cryptosight', 'asic miner', 2, default, default),
(6, '10:ff:e0:67:07:0e', 'Asic-crypto', 'cryptosight', 'asic miner', 2, default, default),

-- Farm 2 / Sessão 1
(7, 'a0:b1:c2:d3:e4:f5', 'Asic-crypto', 'cryptosight', 'asic miner', 3, default, default),
(8, 'a0:b1:c2:d3:e4:f6', 'Asic-crypto', 'cryptosight', 'asic miner', 3, default, default),
(9, 'a0:b1:c2:d3:e4:f7', 'Asic-crypto', 'cryptosight', 'asic miner', 3, default, default),

-- Farm 2 / Sessão 2
(10, 'b0:c1:d2:e3:f4:a5', 'Asic-crypto', 'cryptosight', 'asic miner', 4, default, default),
(11, 'b0:c1:d2:e3:f4:a6', 'Asic-crypto', 'cryptosight', 'asic miner', 4, default, default),
(12, 'b0:c1:d2:e3:f4:a7', 'Asic-crypto', 'cryptosight', 'asic miner', 4, default, default);

select * from maquina;

-- componentes
insert into componente values
(1, 'CPU', '%', default, default),
(2, 'Rede', 'Mbps', default, default),
(3, 'RAM', '%', default, default),
(4, 'Disco', 'GB', default, default),
(5, 'GPU', '%', default, default),
(6, 'Swap', 'GB', default, default),
(7, 'Ventoinha', 'RPM', default, default),
(8, 'Temperatura', '°C', default, default);

select * from componente;


insert into maquina_componente
(id, id_maquina, id_componente, limite_max, limite_min, monitorado)
values
-- Máquina 1
(1, 1, 1, 95.00, 10.00, 1),
(2, 1, 2, 1000.00, 10.00, 1),
(3, 1, 3, 95.00, 0.00, 1),
(4, 1, 4, 700.00, 0.00, 1),
(5, 1, 5, 90.00, 0.00, 1),
(6, 1, 6, 96.00, 0.00, 1),
(7, 1, 7, 4500.00, 600.00, 1),
(8, 1, 8, 80.00, 30.00, 1),

-- Máquina 2
(9, 2, 1, 95.00, 10.00, 1),
(10, 2, 2, 1000.00, 10.00, 1),
(11, 2, 3, 95.00, 0.00, 1),
(12, 2, 4, 700.00, 0.00, 1),
(13, 2, 5, 90.00, 0.00, 1),
(14, 2, 6, 96.00, 0.00, 1),
(15, 2, 7, 4500.00, 600.00, 1),
(16, 2, 8, 80.00, 30.00, 1),

-- Máquina 3
(17, 3, 1, 95.00, 10.00, 1),
(18, 3, 2, 1000.00, 10.00, 1),
(19, 3, 3, 95.00, 0.00, 1),
(20, 3, 4, 700.00, 0.00, 1),
(21, 3, 5, 90.00, 0.00, 1),
(22, 3, 6, 96.00, 0.00, 1),
(23, 3, 7, 4500.00, 600.00, 1),
(24, 3, 8, 80.00, 30.00, 1),

-- Máquina 4
(25, 4, 1, 95.00, 10.00, 1),
(26, 4, 2, 1000.00, 10.00, 1),
(27, 4, 3, 95.00, 0.00, 1),
(28, 4, 4, 700.00, 0.00, 1),
(29, 4, 5, 90.00, 0.00, 1),
(30, 4, 6, 96.00, 0.00, 1),
(31, 4, 7, 4500.00, 600.00, 1),
(32, 4, 8, 80.00, 30.00, 1),

-- Máquina 5
(33, 5, 1, 95.00, 10.00, 1),
(34, 5, 2, 1000.00, 10.00, 1),
(35, 5, 3, 95.00, 0.00, 1),
(36, 5, 4, 700.00, 0.00, 1),
(37, 5, 5, 90.00, 0.00, 1),
(38, 5, 6, 96.00, 0.00, 1),
(39, 5, 7, 4500.00, 600.00, 1),
(40, 5, 8, 80.00, 30.00, 1),

-- Máquina 6
(41, 6, 1, 95.00, 10.00, 1),
(42, 6, 2, 1000.00, 10.00, 1),
(43, 6, 3, 95.00, 0.00, 1),
(44, 6, 4, 700.00, 0.00, 1),
(45, 6, 5, 90.00, 0.00, 1),
(46, 6, 6, 96.00, 0.00, 1),
(47, 6, 7, 4500.00, 600.00, 1),
(48, 6, 8, 80.00, 30.00, 1),

-- Máquina 7
(49, 7, 1, 95.00, 10.00, 1),
(50, 7, 2, 1000.00, 10.00, 1),
(51, 7, 3, 95.00, 0.00, 1),
(52, 7, 4, 700.00, 0.00, 1),
(53, 7, 5, 90.00, 0.00, 1),
(54, 7, 6, 96.00, 0.00, 1),
(55, 7, 7, 4500.00, 600.00, 1),
(56, 7, 8, 80.00, 30.00, 1),

-- Máquina 8
(57, 8, 1, 95.00, 10.00, 1),
(58, 8, 2, 1000.00, 10.00, 1),
(59, 8, 3, 95.00, 0.00, 1),
(60, 8, 4, 700.00, 0.00, 1),
(61, 8, 5, 90.00, 0.00, 1),
(62, 8, 6, 96.00, 0.00, 1),
(63, 8, 7, 4500.00, 600.00, 1),
(64, 8, 8, 80.00, 30.00, 1),

-- Máquina 9
(65, 9, 1, 95.00, 10.00, 1),
(66, 9, 2, 1000.00, 10.00, 1),
(67, 9, 3, 95.00, 0.00, 1),
(68, 9, 4, 700.00, 0.00, 1),
(69, 9, 5, 90.00, 0.00, 1),
(70, 9, 6, 96.00, 0.00, 1),
(71, 9, 7, 4500.00, 600.00, 1),
(72, 9, 8, 80.00, 30.00, 1),

-- Máquina 10
(73, 10, 1, 95.00, 10.00, 1),
(74, 10, 2, 1000.00, 10.00, 1),
(75, 10, 3, 95.00, 0.00, 1),
(76, 10, 4, 700.00, 0.00, 1),
(77, 10, 5, 90.00, 0.00, 1),
(78, 10, 6, 96.00, 0.00, 1),
(79, 10, 7, 4500.00, 600.00, 1),
(80, 10, 8, 80.00, 30.00, 1),

-- Máquina 11
(81, 11, 1, 95.00, 10.00, 1),
(82, 11, 2, 1000.00, 10.00, 1),
(83, 11, 3, 95.00, 0.00, 1),
(84, 11, 4, 700.00, 0.00, 1),
(85, 11, 5, 90.00, 0.00, 1),
(86, 11, 6, 96.00, 0.00, 1),
(87, 11, 7, 4500.00, 600.00, 1),
(88, 11, 8, 80.00, 30.00, 1),

-- Máquina 12
(89, 12, 1, 95.00, 10.00, 1),
(90, 12, 2, 1000.00, 10.00, 1),
(91, 12, 3, 95.00, 0.00, 1),
(92, 12, 4, 700.00, 0.00, 1),
(93, 12, 5, 90.00, 0.00, 1),
(94, 12, 6, 96.00, 0.00, 1),
(95, 12, 7, 4500.00, 600.00, 1),
(96, 12, 8, 80.00, 30.00, 1);

select * from maquina_componente;

update maquina_componente
set monitorado = 0
where id_componente in (2, 5, 7, 8);

select * from componente;
select * from maquina_componente;


insert into maquina_criptomoeda (id_maquina, id_criptomoeda)
values
(1, 1), (2, 1), (3, 1),
(4, 1), (5, 1), (6, 1),
(7, 1), (8, 1), (9, 1),
(10, 1), (11, 1), (12, 1);


-- pagamento
insert into pagamento
(id_usuario, id_farm, valor, categoria)
values
(1, 1, 1000.00, 'Local de Farm comprado'),
(1, 2, 1500.00, 'Local de Farm comprado'),
(2, 1, 2500.00, 'Componente comprado'),
(2, 2, 1800.00, 'Rig comprada'),
(3, 1, 450.00, 'Componente trocado'),
(3, 2, 600.00, 'Componente comprado');


