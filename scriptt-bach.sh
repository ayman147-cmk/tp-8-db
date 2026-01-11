DB_NAME="universite"
BACKUP_PATH="./backups_tp8"

# le dossier de sauvegard :
mkdir -p $BACKUP_PATH
# Exportation de donnes et structure :
mysqldump -u root -p $DB_NAME > $BACKUP_PATH/full_dump_$(date +%F).sql

# Exportation pour l'étape 9

mysqldump -u root -p $DB_NAME COURS ENSEIGNEMENT > $BACKUP_PATH/tables_specifiques.sql

# Optimisation des tables pour libérer de l'espace et mettre à jour les index
mysql -u root -p -e "ANALYZE TABLE $DB_NAME.INSCRIPTION; OPTIMIZE TABLE $DB_NAME.INSCRIPTION;"