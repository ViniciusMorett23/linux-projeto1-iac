#!/bin/bash


echo "criando usuarios do sistema...."

useradd guest10 -c "usuario convidado" -s /bin/bash -m -p $(openssl passwd -6 123456)
passwd guest10 -e

useradd guest11 -c "usuario convidado" -s /bin/bash -m -p $(openssl passwd -6 123456)
passwd guest11 -e

useradd guest12 -c "usuario convidado" -s /bin/bash -m -p $(openssl passwd -6 123456)
passwd guest12 -e

useradd guest13 -c "usuario convidado" -s /bin/bash -m -p $(openssl passwd -6 123456)
passwd guest13 -e

useradd guest14 -c "usuario convidado" -s /bin/bash -m -p $(openssl passwd -6 123456)
passwd guest14 -e


echo "finalizado!!"

