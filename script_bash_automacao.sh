#!/bin/bash

# Criar diretórios iniciais
echo "Criando diretórios iniciais..."
mkdir /publico /adm /ven /sec
echo "Diretórios criados (publico, adm, ven, sec) todos na raiz."

# Criar grupos
echo "Criando Grupos..."
groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC
echo "Grupos criados com sucesso!"

# Criar usuários (alterei na criptografia da senha o que o professor Denilson ensina como -crypt por -6 devido a atualizações do Linux)
## Criando usuários do  grupo ADM
useradd carlos -c "Carlos da Silva" -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_ADM
useradd maria -c "Maria Souza" -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_ADM
useradd joao -c "João Lima" -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_ADM

## Criando usuários do grupo VEN
useradd debora -c "Débora Paes" -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_VEN
useradd sebastiana -c "Sebastiana de Moraes" -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_VEN
useradd roberto -c "Roberto de Oliveira" -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_VEN

## Criando usuários do grupo SEC
useradd josefina -c "Josefina Gomes" -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_SEC
useradd amanda -c "Amanda Carregaro" -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_SEC
useradd rogerio -c "Rogério Cordeiro" -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_SEC

# Especificando regras de permissões
echo "Configurando donos e permissões dos diretórios..."
chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

echo "Script Finalizado com Sucesso... Parabéns! by Jardel"
