# Smart Anomaly Manager

Application mobile Android de gestion et de préqualification des anomalies terrain, réalisée avec **Flutter** et **Dart** dans le cadre d’un projet de stage chez **SOTETEL**.

L’application transforme une observation terrain en un ticket structuré et traçable. Elle fonctionne entièrement **hors ligne** : les comptes, anomalies, photos, événements et recommandations sont conservés localement sur le téléphone, sans serveur central ni connexion obligatoire.

> Le prototype vise une seule installation Android. Les données affichées dans les captures sont des données de démonstration.

## Résultat réalisé

Le projet couvre le parcours opérationnel complet :

1. création du premier compte administrateur ;
2. création et approbation des comptes techniciens ;
3. déclaration guidée d’une anomalie avec site, équipement, description, GPS et photos ;
4. calcul local de la criticité et affichage d’une recommandation ;
5. suivi du traitement jusqu’à la clôture ;
6. archivage administratif et conservation de l’historique ;
7. consultation d’un dashboard local ;
8. export d’une sauvegarde ZIP exploitable sur Android.

| Indicateur | Valeur |
|---|---:|
| Tables SQLite | 5 |
| Règles de préqualification locales | 20 |
| Photos maximales par anomalie | 4 |
| Rôles applicatifs | 3 |
| Langues | Français, anglais et arabe |
| Tests automatisés | 18 |

## Captures de l’application

### Authentification et récupération

| Premier administrateur | Code de récupération | Connexion |
|:---:|:---:|:---:|
| <img src="./Premier%20lancement.jpg" width="240" alt="Création du premier administrateur"> | <img src="docs/screenshots/recovery-code.jpg" width="240" alt="Code de récupération à usage unique"> | <img src="docs/screenshots/login.jpg" width="240" alt="Écran de connexion"> |

Le premier compte créé sur une installation devient administrateur. Les comptes suivants sont enregistrés comme techniciens en attente d’approbation. Chaque compte reçoit un code de récupération affiché une seule fois ; après utilisation, ce code est renouvelé.

### Pilotage et consultation des anomalies

| Dashboard et activité | Indicateurs locaux | Liste et filtres |
|:---:|:---:|:---:|
| <img src="docs/screenshots/dashboard-activity.jpg" width="240" alt="Dashboard et activité récente"> | <img src="docs/screenshots/dashboard-kpis.jpg" width="240" alt="Indicateurs du dashboard"> | <img src="docs/screenshots/anomalies-list.jpg" width="240" alt="Liste des anomalies et filtres"> |

Le dashboard calcule les indicateurs directement depuis SQLite : anomalies actives, priorités hautes, dossiers en traitement, répartition par statut, principales catégories et activité récente. La liste permet une recherche par référence, titre, site ou compte créateur, ainsi qu’un filtrage par statut.

### Détail, archivage et administration

| Détail et recommandation | Archives | Comptes et préférences |
|:---:|:---:|:---:|
| <img src="docs/screenshots/anomaly-details.jpg" width="240" alt="Détail d’une anomalie et recommandation"> | <img src="docs/screenshots/archives.jpg" width="240" alt="Liste des anomalies archivées"> | <img src="docs/screenshots/settings-accounts.jpg" width="240" alt="Gestion des comptes et paramètres"> |

Chaque fiche conserve l’auteur, le site, la criticité, la description, la recommandation, la localisation et l’historique des changements. Une anomalie clôturée ne peut plus être modifiée ; un administrateur peut archiver une anomalie résolue ou clôturée. Les paramètres séparent les administrateurs de l’équipe technique et donnent accès aux actions autorisées selon le rôle.

### Export local

<p align="center">
  <img src="docs/screenshots/export-json.jpg" width="280" alt="Contenu JSON de la sauvegarde locale">
</p>

L’export produit un fichier ZIP partageable contenant :

- `smart_anomaly_backup.json` : comptes, anomalies, photos et événements ;
- `LISEZ-MOI.txt` : date de l’export et compteurs ;
- le dossier des photos avec des chemins relatifs.

La restauration automatique n’appartient pas au noyau fonctionnel actuel.

## Fonctionnalités principales

### Comptes, rôles et sécurité

- trois rôles : **administrateur**, **approbateur** et **technicien** ;
- approbation obligatoire avant la première connexion d’un technicien ;
- choix d’un successeur administrateur confirmé en deux étapes ;
- suppression de compte réservée à l’administrateur, avec protection du compte courant et du dernier administrateur ;
- mots de passe et codes de récupération dérivés avec **Argon2id** et un sel aléatoire ;
- code de récupération renouvelé après une réinitialisation réussie ;
- session active conservée dans la base locale.

### Ticket d’anomalie

- référence générée automatiquement ;
- date et heure fournies par l’appareil ;
- site, type et code d’équipement ;
- catégorie et type d’incident ;
- description libre du technicien ;
- coordonnées GPS et précision de la mesure ;
- jusqu’à quatre photos stockées avec le ticket ;
- nom et identifiant du compte créateur visibles dans la liste et le détail.

### Préqualification déterministe

Le moteur de règles fonctionne sans réseau à partir du catalogue JSON embarqué dans `assets/config/`.

```text
catégorie + type d’incident + description
                  ↓
normalisation de la casse et des accents
                  ↓
score des règles actives et sélection du meilleur résultat
                  ↓
criticité + recommandation textuelle
```

Le score privilégie la catégorie et le type d’incident, puis recherche les mots-clés dans la description. Une règle n’est retenue que si son score atteint le seuil minimal de 60. En l’absence de correspondance suffisante, l’application affiche :

> Aucune recommandation prédéfinie trouvée. Effectuer un diagnostic manuel.

La recommandation assiste le technicien ; elle ne remplace pas son diagnostic.

### Cycle de vie et traçabilité

```text
Nouvelle → En cours → Résolue → Clôturée → Archivée
```

- seules les transitions prévues par le workflow sont acceptées ;
- le créateur ou un administrateur peut traiter le ticket selon les permissions ;
- une anomalie clôturée ou archivée devient non modifiable ;
- l’archivage est réservé à l’administrateur ;
- chaque création, modification, transition et archivage produit un événement historisé.

### Interface et accessibilité

- interface Material 3 adaptée aux écrans Android ;
- navigation persistante entre dashboard, anomalies, archives et paramètres ;
- thème clair ou sombre ;
- interface française, anglaise et arabe ;
- écran « À propos » avec les informations techniques du projet.

## Architecture technique

Le code suit une organisation **feature-first**. Chaque fonctionnalité sépare la présentation, le domaine et les données.

```text
lib/
├── app/                       # démarrage, thème, routes, localisation
├── core/
│   ├── database/              # Drift, SQLite et cinq tables
│   ├── security/              # hachage Argon2id
│   └── services/              # photos et export ZIP
├── features/
│   ├── auth/                  # comptes, connexion, approbation, récupération
│   ├── anomaly/               # création, recherche, détail et workflow
│   ├── archive/               # consultation des tickets archivés
│   ├── exports/               # génération et partage de la sauvegarde
│   ├── history/               # journal des événements
│   ├── home/                  # shell de navigation et dashboard
│   ├── rules/                 # chargement JSON et moteur de préqualification
│   └── settings/              # comptes, thème, langues et à-propos
└── shared/                    # composants et énumérations communs
```

```mermaid
flowchart LR
    UI[Pages et widgets Flutter] --> STATE[Riverpod]
    STATE --> DOMAIN[Services métier et repositories]
    DOMAIN --> DB[(Drift / SQLite)]
    DOMAIN --> RULES[Catalogues JSON locaux]
    DOMAIN --> DEVICE[GPS, photos et fichiers]
```

### Stockage local

La base Drift contient cinq tables :

- `users` : comptes, rôles, états et informations d’approbation ;
- `app_sessions` : session actuellement ouverte ;
- `anomalies` : contenu métier et état du ticket ;
- `anomaly_photos` : chemins, ordre et métadonnées des photos ;
- `anomaly_events` : historique auditable des actions.

### Technologies utilisées

| Domaine | Technologie |
|---|---|
| Application mobile | Flutter, Dart, Material 3 |
| Gestion d’état | Riverpod |
| Navigation | GoRouter |
| Base locale | Drift et SQLite |
| Sécurité | `cryptography`, Argon2id |
| Localisation | `flutter_localizations`, `intl` |
| GPS et médias | `geolocator`, `image_picker` |
| Export | `archive`, `share_plus` |
| Préférences | `shared_preferences` |

## Configuration métier

Les données de référence sont versionnées dans `assets/config/` :

- `categories.json` ;
- `sites.json` ;
- `equipment_types.json` ;
- `rules.json` ;
- `recommendations.json`.

L’ajout d’un nouveau cas connu se fait dans le catalogue de règles avec un identifiant, une catégorie, un type d’incident, des mots-clés, une criticité et une recommandation générale.

## Lancer le projet

### Prérequis

- Flutter avec un SDK Dart compatible `>= 3.12.0 < 4.0.0` ;
- Android Studio et un SDK Android configuré ;
- un émulateur Android ou un téléphone avec le débogage USB activé.

### Installation

```powershell
git clone https://github.com/wselmi610-cyber/sotetel-anomaly-app.git
cd sotetel-anomaly-app
flutter pub get
flutter run
```

Pour choisir un appareil précis :

```powershell
flutter devices
flutter run -d <device-id>
```

### Générer l’APK de démonstration

```powershell
flutter build apk --debug
```

L’APK est produit dans `build/app/outputs/flutter-apk/app-debug.apk`.

## Tests

La suite automatisée couvre notamment :

- la persistance Drift ;
- la création du premier administrateur ;
- l’approbation et la suppression sécurisée des comptes ;
- la récupération du mot de passe et la rotation du code ;
- la création et l’historique d’une anomalie ;
- le chargement et la validation du catalogue JSON ;
- le moteur de règles, la normalisation et le message de repli ;
- la persistance du thème et de la langue.

```powershell
flutter analyze
flutter test
```

État vérifié : **18 tests réussis**.

## Limites actuelles

- les données restent liées à une seule installation Android ;
- il n’existe pas encore de serveur central ni de synchronisation multi-appareils ;
- l’export ZIP n’est pas chiffré et aucun import contrôlé n’est fourni ;
- l’heure et la localisation dépendent de l’appareil ;
- la préqualification actuelle repose sur des règles explicables, pas sur un modèle d’intelligence artificielle.

## Perspectives

- API centrale avec Spring Boot et PostgreSQL ;
- synchronisation des comptes, tickets et médias entre plusieurs sites ;
- chiffrement des sauvegardes et restauration contrôlée ;
- notifications, supervision et gestion des conflits hors ligne ;
- collecte et annotation des données pour introduire un moteur d’IA de préqualification, avec validation humaine.

## Documentation complémentaire

- [Guide de réalisation et décisions du projet](docs/PROJECT_COMPLETION_GUIDE.md)
- [Architecture technique détaillée, fichier par fichier](docs/ARCHITECTURE_TECHNIQUE_COMPLETE.md)

## Contexte académique

Projet de stage réalisé par **Wael Selmi** dans le cadre de sa formation à **ENICarthage**, avec un cas d’usage terrain SOTETEL et un encadrement assuré par **M. Mourad Ben Mnia**.
