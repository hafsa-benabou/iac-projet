# TP1 : configuration manuelle et automatisée

Groupe : `____`  |  Réalisé par : Hafsa Benabou  |  Date : `____`
Machine utilisée (VM du groupe ou WSL Ubuntu, version) : `____`

> Les champs `____` sont à remplir avec tes propres mesures et résultats.

## Étape 1 : Nginx à la main

Heure de début : `____`  |  Heure de fin : `____`  |  **Temps total : `____` min**

| # | Action | Commande | Résultat attendu | OK ? |
|---|---|---|---|---|
| 1 | Se connecter (VM seulement) | `ssh etudiant@<ip-vm>` | Invite de commande de la VM | |
| 2 | Mettre à jour la liste des paquets | `sudo apt-get update` | `Reading package lists... Done` | |
| 3 | Installer Nginx | `sudo apt-get install -y nginx` | Pas d'erreur | |
| 4a | Vérifier qu'il tourne | `systemctl status nginx --no-pager` | `active (running)` | |
| 4b | Vérifier le démarrage au boot | `systemctl is-enabled nginx` | `enabled` | |
| 5 | Remplacer la page d'accueil | `echo "<h1>Groupe N</h1>" \| sudo tee /var/www/html/index.html` | Le texte s'affiche | |
| 6 | Tester le port 80 | `curl http://localhost` | `<h1>Groupe N</h1>` | |

**Erreurs, fautes de frappe et recherches Internet :**

1. `____`

## Étape 2 : PostgreSQL par script

Script : `install.sh`  |  Temps de la 1re exécution : `____`

| | 1re exécution | 2e exécution |
|---|---|---|
| Code de retour (`echo $?`) | `____` | `____` |
| Lignes `db.local` (`grep -c db.local /etc/hosts`) | `____` | `____` |
| Dernier message affiché | `____` | `____` |

**Que se passe-t-il à la deuxième exécution ?**
Le script échoue sur `createuser` : le rôle `app` existe déjà.

**Combien de lignes `db.local` dans `/etc/hosts` ?**
Deux. `echo >>` ajoute une ligne à chaque exécution, sans vérifier si elle existe.

**La commande `createdb` a-t-elle tourné ? Pourquoi ?**
Oui à la première exécution, non à la deuxième. `createuser` échoue juste avant, et `set -e` arrête le script à la première erreur.

**Et si l'erreur était sur la première ligne ?**
Avec `set -e`, le script s'arrêterait tout de suite et rien ne serait modifié. Une erreur au milieu est plus gênante : une partie des changements est faite, l'autre non.

**Conclusion :** le script fonctionne une fois, mais il n'est pas idempotent.
Une version corrigée est dans `install_idempotent.sh`.

## Étape 3 : playbook Ansible

Playbook : `site.yml`  |  Temps de la 1re exécution : `____`

| | ok | changed | failed |
|---|---|---|---|
| 1re exécution | `____` | `____` | `____` |
| 2e exécution | `____` | `____` | `____` |

**Interprétation :** `changed=0` à la deuxième exécution montre que l'état voulu est déjà atteint. Le playbook est idempotent.

## Étape 4 : bilan

| Méthode | Temps mesuré | Estimation pour 20 serveurs | Erreurs | 2e exécution |
|---|---|---|---|---|
| À la main (Nginx) | `____` | temps x 20 = `____` | `____` | Tout est à refaire et à vérifier soi-même |
| Script (PostgreSQL) | `____` | `____` | `____` | Échec sur `createuser`, ligne en double dans `/etc/hosts` |
| Playbook Ansible | `____` | `____` | `____` | `changed=0`, rien à faire |

**Conclusion du groupe :** `____`
