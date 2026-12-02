-- PARA TESTE NO INSERT DA MÁQUINA COLOQUE O MAC DO SEU DISPOSITIVO

use cryptosight;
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

insert into criptomoeda (nome , simbolo) values 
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


insert into empresa (razao_social, senha, telefone, email, nome_fantasia, cnpj) values
('cryptosight LTDA','1234','11987654321', 'crypto@sight.com' ,'CryptoSight', 12345678910110);



select * from empresa;

insert into farm values (1, "cryptosight farm 1", 1, null, 1000.0, 10 , default, default);

select * from farm;

insert into sessao values (1 , "corredor A" , "lado esquerdo da entrada" , 1 , default , default);

-- coloca seu mac adress aqui
insert into maquina values (1, "14:13:33:89:5d:4b", "Asic-crypto", "cryptosight", "asic miner", 1, default, default);


insert into componente values (1, 'CPU', '%', default, default),
(2 , 'Rede', 'Mbps', default, default),
(3, 'RAM', '%', default, default),
(4 , 'Disco', 'GB', default, default),
(5, 'GPU', '%', default, default),
(6, 'Swap', 'GB', default, default),
(7, 'Ventoinha', 'RPM', default, default),
(8, 'Temperatura', '°C', default, default);

select * from componente;

insert into maquina_componente values(1, 1, 1, 95.00, 10.00, 1, default, default),      
(2, 1, 2, 1000.00, 10.00, 1, default, default),   
(3, 1, 3, 95.00, 0.00, 1, default, default),      
(4, 1, 4, 700.00, 0.00, 1, default, default),     
(5, 1, 5, 90.00, 0.00, 1, default, default),     
(6, 1, 6, 96.00, 0.00, 1, default, default),       
(7, 1, 7, 4500.00, 600.00, 1, default, default),  
(8, 1, 8, 80.00, 30.00, 1, default, default);

select * from maquina_componente;
select * from componente;
update maquina_componente set monitorado = 0 where id_componente in (2, 5 , 7 , 8);
select * from alerta;


select * from farm;
select * from empresa;
select * from maquina;
select * from sessao;
select * from maquina;

select e.id , m.mac_address from empresa e join farm f on f.id_empresa = e.id join sessao s on s.id_farm = f.id join maquina m on m.id_sessao = s.id where m.mac_address = 'xx:xx:xx:xx:xx:xx';

select c.nome from empresa e join farm f on f.id_empresa = e.id join sessao s on s.id_farm = f.id join maquina m on m.id_sessao = s.id join maquina_componente mc on mc.id_maquina = m.id join componente c on c.id = mc.id_componente where m.mac_address = 'xx:xx:xx:xx:xx:xx' and mc.monitorado = 1;