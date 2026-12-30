#!/bin/bash
set -e
apt-get update
apt-get install -y postgresql
echo "127.0.0.1 db.local" >> /etc/hosts
sudo -u postgres createuser app
sudo -u postgres createdb -O app appdb
