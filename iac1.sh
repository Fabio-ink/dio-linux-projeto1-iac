#!/bin/bash

echo "Criando diretórios..."

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "Criando grupos de usuários..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Criando usuários..."

useradd julia -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_ADM
useradd renato -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_ADM
useradd renan -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_ADM

useradd gabriel -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_VEN
useradd lara -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_VEN
useradd sandra -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_VEN

useradd marcelo -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SEC
useradd fabricio -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SEC
useradd rodrigo -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SEC

echo "Especificando permissões dos diretórios...."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

echo "Fim....."

