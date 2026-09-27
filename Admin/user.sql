-- use o root para criar o usuario
use cryptosight;

create user 'crypto_user'@'%' identified by 'sptech';

grant select, update, insert, delete on cryptosight.* to 'crypto_user'@'%';

flush privileges;