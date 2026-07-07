## 🎮 FiveM RP Server - Base Personnalisée

Serveur FiveM RP développé from scratch avec une architecture modulaire.

### 📋 Fonctionnalités de base

- ✅ Système d'authentification (login/register)
- ✅ Gestion des personnages
- ✅ Système d'argent (cash/banque)
- ✅ Système d'emplois
- ✅ Base de données MySQL complète

### 📁 Structure du projet

```
fivem-rp-server/
├── sql/
│   └── database.sql          # Schéma de base de données
├── resources/
│   └── core/
│       ├── auth/             # Système d'authentification
│       ├── character/        # Gestion personnages
│       ├── money/            # Système d'argent
│       └── jobs/             # Système d'emplois
├── server.cfg                # Configuration serveur
└── README.md
```

### 🚀 Installation

#### 1. Base de données

1. Accédez à **PHPMyAdmin** sur votre panel YorkHost
2. Créez une nouvelle base de données : `fivem_db`
3. Importez le fichier `sql/database.sql`

#### 2. Configuration du serveur

Modifiez `server.cfg` avec vos identifiants MySQL:

```cfg
set mysql_connection_string "mysql://UTILISATEUR:MOT_DE_PASSE@HOST/fivem_db"
```

#### 3. Upload des fichiers

Utilisez FTP pour télécharger:
- Le dossier `resources/` dans `/resources/` du serveur
- Le fichier `server.cfg` à la racine du serveur

#### 4. Démarrage

Redémarrez le serveur depuis votre panel YorkHost.

### 📝 Commandes disponibles

#### Authentification
- `/register <username> <password>` - Créer un compte
- `/login <username> <password>` - Se connecter
- `/logout` - Se déconnecter

#### Personnages
- `/newchar <prenom> <nom> [age] [M/F]` - Créer un personnage
- `/mychar` - Voir mes personnages
- `/play [1-9]` - Jouer avec un personnage

#### Argent
- `/balance` - Voir mon solde
- `/givemoney <montant>` - Recevoir de l'argent (TEST)
- `/withdrawbank <montant>` - Retirer de la banque
- `/depositbank <montant>` - Déposer à la banque

#### Emplois
- `/joblist` - Liste des emplois
- `/job <nom>` - Changer d'emploi
- `/myjob` - Mon emploi actuel

### 🔧 Configuration MySQL

**Connection String Format:**
```
mysql://[user]:[password]@[host]/[database]
```

**Exemple avec YorkHost:**
```
mysql://root:votreMotDePass@127.0.0.1/fivem_db
```

### 📚 Tables de base de données

- `users` - Comptes utilisateurs
- `characters` - Personnages
- `jobs` - Définition des emplois
- `job_grades` - Grades d'emplois
- `vehicles` - Véhicules personnels
- `properties` - Propriétés/Maisons
- `inventory` - Inventaires
- `logs` - Historique des actions

### 🎯 Prochaines étapes

- [ ] Système de véhicules personnels
- [ ] Système de propriétés/maisons
- [ ] Système de police (arrestation, amendes)
- [ ] Système de santé/hôpital
- [ ] Système d'inventaire
- [ ] Admin panel
- [ ] Système de gangs/factions
- [ ] Systèmes de braquage
- [ ] Missions de jobs

### 🐛 Support

Pour toute question ou bug, consultez les logs du serveur.

### 📄 Licence

This project is custom. All rights reserved.

---

**Bon RP! 🎮**
