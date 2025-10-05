#!/bin/bash

echo "Criando usuários do sistema...."

useradd usuconv10 -c "Usuário convidado" -s /bin/bash -m -p $(openssl passwd -crypt Senha123)
passwd usuconv10 -e

useradd usuconv11 -c "Usuário convidado" -s /bin/bash -m -p $(openssl passwd -crypt Senha123)
passwd usuconv11 -e

useradd usuconv12 -c "Usuário convidado" -s /bin/bash -m -p $(openssl passwd -crypt Senha123)
passwd usuconv12 -e

useradd usuconv13 -c "Usuário convidado" -s /bin/bash -m -p $(openssl passwd -crypt Senha123)
passwd usuconv13 -e

echo "Finalizado!!"
