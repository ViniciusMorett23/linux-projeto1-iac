#!/bin/bash 

echo "criando diretorios..."

mkdir /public
mkdir /hp
mkdir /got
mkdir /st

echo "criando grupos de usuarios..."

groupadd GRP_HP
groupadd GRP_GOT
groupadd GRP_ST

echo "criando usuarios..."

useradd -m harry -s/bin/bash -p $(openssl passwd -6 123) -G GRP_HP
useradd -m rony -s/bin/bash -p $(openssl passwd -6 123) -G GRP_HP
useradd -m hermione -s/bin/bash -p $(openssl passwd -6 123) -G GRP_HP

useradd -m snow -s/bin/bash -p $(openssl passwd -6 123) -G GRP_GOT
useradd -m tyrion -s/bin/bash -p $(openssl passwd -6 123) -G GRP_GOT
useradd -m danerys -s/bin/bash -p $(openssl passwd -6 123) -G GRP_GOT

useradd -m onze -s/bin/bash -p $(openssl passwd -6 123) -G GRP_ST
useradd -m mike -s/bin/bash -p $(openssl passwd -6 123) -G GRP_ST
useradd -m will -s/bin/bash -p $(openssl passwd -6 123) -G GRP_ST

echo "especificando permissoes nos diretorios..."

chown root:GRP_HP /hp
chown root:GRP_GOT /got
chown root:GRP_ST /st

chmod 770 /hp
chmod 770 /got
chmod 770 /st 
