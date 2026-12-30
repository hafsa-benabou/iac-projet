#!/bin/bash
# Version idempotente de install.sh : chaque action vérifie d'abord l'état.
set -e
apt-get update
apt-get install -y postgresql

# Ajouter la ligne seulement si elle est absente
grep -qxF "127.0.0.1 db.local" /etc/hosts || echo "127.0.0.1 db.local" >> /etc/hosts

# Créer le rôle seulement s'il n'existe pas
sudo -u postgres psql -tAc "SELECT 1 FROM pg_roles WHERE rolname='app'" | grep -q 1 \
  || sudo -u postgres createuser app

# Créer la base seulement si elle n'existe pas
sudo -u postgres psql -tAc "SELECT 1 FROM pg_database WHERE datname='appdb'" | grep -q 1 \
  || sudo -u postgres createdb -O app appdb
