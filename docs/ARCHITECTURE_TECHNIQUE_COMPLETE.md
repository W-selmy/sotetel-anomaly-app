# Architecture technique complète — Smart Anomaly Manager

## 1. Description générale du projet

Smart Anomaly Manager est une application Flutter Android de gestion locale
d'anomalies terrain. Un utilisateur se connecte avec un compte enregistré sur
le téléphone, déclare une panne, joint éventuellement sa position GPS et des
photos, puis l'application calcule une criticité et affiche une recommandation
à partir de règles JSON embarquées.

L'application fonctionne hors ligne. Elle ne contient ni API distante, ni
serveur Spring Boot, ni synchronisation entre appareils. Dans ce document, le
mot **backend** désigne donc le backend embarqué dans l'application :

- base SQLite locale pilotée par Drift ;
- dépôts Dart qui lisent et modifient les données ;
- contrôle des rôles et des permissions ;
- moteur de recommandations ;
- hachage des mots de passe ;
- stockage des photos ;
- création des sauvegardes ZIP.

Le **frontend** est l'interface Flutter Material 3 : écrans, formulaires,
navigation, dashboard, états de chargement et dialogues de confirmation.

## 2. Vue d'ensemble de l'architecture

Le code applicatif suit une organisation **feature-first**, complétée par une
séparation en couches :

```text
lib/
├── app/                    configuration globale de l'application
├── core/                   services techniques partagés
├── features/
│   ├── auth/               comptes et sessions
│   ├── anomaly/            création et traitement des anomalies
│   ├── archive/            consultation des archives
│   ├── home/               coque principale et dashboard
│   ├── rules/              catalogue et moteur de recommandations
│   └── settings/           comptes, thème, langue, export et À propos
└── shared/                 composants et énumérations transverses
```

À l'intérieur d'une fonctionnalité importante :

```text
feature/
├── data/                   implémentation concrète : Drift, JSON, fichiers
├── domain/                 objets métier, contrats et règles pures
└── presentation/           providers Riverpod, pages et widgets Flutter
```

Les dépendances suivent principalement ce sens :

```text
Page Flutter
    ↓ observe/appelle
Provider Riverpod
    ↓ utilise
Contrat du domaine (Repository)
    ↓ implémenté par
Repository local
    ↓ lit/écrit
SQLite Drift / JSON / stockage du téléphone
```

Cette séparation permet de tester le moteur de règles et les dépôts sans lancer
une interface Android complète.

## 3. Démarrage et flux global

1. `lib/main.dart` initialise Flutter et crée un `ProviderScope`.
2. `lib/app/app.dart` lit les préférences persistantes et construit
   `MaterialApp.router`.
3. `lib/app/router/app_router.dart` ouvre la route racine.
4. `AuthGate` interroge `AuthController`.
5. Si la base est vide, l'écran du premier administrateur est affiché.
6. Si des comptes existent mais qu'aucune session n'est active, l'écran de
   connexion est affiché.
7. Si une session valide existe, `HomeShellPage` affiche les quatre sections :
   dashboard, anomalies, archives et paramètres.
8. Les pages observent des providers Riverpod. Les providers utilisent les
   repositories, qui appliquent les permissions avant toute écriture.
9. Drift émet des flux réactifs après une modification ; les listes et le
   dashboard se recalculent automatiquement.

## 4. Architecture des données

### 4.1 Table `Users`

Elle conserve l'identité locale, l'authentification et les autorisations :

- UUID interne `id` ;
- identifiant de connexion unique `loginId` ;
- nom affiché `displayName` ;
- hash et sel du mot de passe ;
- hash et sel du code de récupération ;
- rôle `admin`, `approver` ou `technician` ;
- statut `pending`, `active`, `disabled` ou `deleted` ;
- dates de création, approbation et dernière connexion ;
- identifiant du compte ayant approuvé l'utilisateur.

La suppression d'un compte est logique : la ligne reste dans la table avec le
statut `deleted`. Cette décision conserve le nom et l'identifiant de l'auteur
sur ses anciennes anomalies.

### 4.2 Table `AppSessions`

Elle contient la session locale active. Son identifiant a la valeur fixe `1`,
ce qui matérialise une seule session à la fois sur l'appareil. Une connexion
supprime l'ancienne session puis crée la nouvelle dans une transaction.

### 4.3 Table `Anomalies`

Elle porte le ticket complet :

- UUID et référence lisible `ANO-AAAAMMJJ-XXXX` ;
- UUID du créateur ;
- site, site personnalisé, équipement et code équipement ;
- titre, description, catégorie et type d'incident ;
- criticité, statut et recommandation ;
- règle sélectionnée et score obtenu ;
- latitude, longitude, précision et date de capture GPS ;
- dates d'occurrence, création et mise à jour ;
- dates de résolution, clôture et archivage ;
- UUID de l'administrateur ayant archivé.

### 4.4 Table `AnomalyPhotos`

Elle ne stocke pas les images dans SQLite. Elle stocke leur métadonnée :
chemin relatif, date, ordre d'affichage, taille et hash SHA-256 optionnel. Le
fichier image réel se trouve dans le dossier privé de l'application.

### 4.5 Table `AnomalyEvents`

Elle forme la piste d'audit d'une anomalie : création, modification, changement
de statut et archivage. Chaque événement connaît l'acteur, l'ancien statut, le
nouveau statut, un résumé, une date et une zone JSON optionnelle.

### 4.6 Relations logiques

Drift ne déclare pas de clés étrangères dans la version actuelle, mais le code
maintient ces relations :

```text
Users.id ─────────────── Anomalies.createdByUserId
Users.id ─────────────── AnomalyEvents.actorUserId
Users.id ─────────────── AppSessions.userId
Anomalies.id ─────────── AnomalyPhotos.anomalyId
Anomalies.id ─────────── AnomalyEvents.anomalyId
```

## 5. Description fichier par fichier — racine

| Fichier | Contenu et responsabilité |
|---|---|
| `README.md` | Présentation courte du produit, fonctionnalités disponibles, commandes de lancement, emplacement de l'APK et liste des fichiers métier JSON. |
| `pubspec.yaml` | Manifeste Flutter. Déclare Dart, les dépendances, les outils de génération et les dossiers d'assets. |
| `pubspec.lock` | Versions exactes résolues des packages. Il rend les installations reproductibles et ne doit pas être modifié manuellement. |
| `analysis_options.yaml` | Active les règles de qualité `flutter_lints` utilisées par `flutter analyze`. |
| `docs/PROJECT_COMPLETION_GUIDE.md` | Cahier de réalisation et décisions fonctionnelles prises pendant le développement. |
| `docs/ARCHITECTURE_TECHNIQUE_COMPLETE.md` | Le présent document : cartographie du code et explication des flux complexes. |
| `app/app.dart` | Ancien fichier vide hors de `lib/`. Il n'est pas compilé et peut être supprimé. |
| `database/app_database.dart` | Ancien fichier vide hors de `lib/`. La vraie base est dans `lib/core/database/`. |
| `docs/Architecture`, `docs/DDD`, `docs/JSON`, `docs/Meeting`, `docs/UML` | Placeholders vides historiques. Ils n'interviennent pas dans l'application. |

### Dépendances importantes de `pubspec.yaml`

| Package | Utilisation |
|---|---|
| `flutter_riverpod` | Injection des services et gestion réactive de l'état. |
| `go_router` | Route racine de l'application. |
| `drift`, `drift_flutter` | Modèle typé et accès à SQLite. |
| `shared_preferences` | Persistance du thème et de la langue. |
| `cryptography` | Hachage Argon2id des secrets. |
| `geolocator` | Permissions et position GPS. |
| `image_picker` | Prise/sélection de photos. |
| `path_provider`, `path` | Emplacements privés et construction sûre des chemins. |
| `archive` | Encodage ZIP de la sauvegarde. |
| `share_plus` | Ouverture de la feuille de partage Android. |
| `uuid` | Identifiants uniques des comptes, tickets, photos et événements. |
| `intl` | Formatage des dates et noms de sauvegarde. |
| `build_runner`, `drift_dev` | Génération de `app_database.g.dart`. |

## 6. Description fichier par fichier — `lib/app`

| Fichier | Contenu et responsabilité |
|---|---|
| `lib/main.dart` | Point d'entrée. Garantit l'initialisation des bindings Flutter et place toute l'application sous `ProviderScope`. |
| `lib/app/app.dart` | Construit `MaterialApp.router`, applique thème, mode sombre, langue, délégations de localisation et routeur. |
| `lib/app/config/app_config.dart` | Constantes d'identité de l'application : nom et informations globales. |
| `lib/app/router/app_routes.dart` | Noms/chemins de routes centralisés. |
| `lib/app/router/app_router.dart` | Configuration GoRouter. La version actuelle possède une route racine dont `AuthGate` choisit dynamiquement le contenu. Les pages secondaires utilisent surtout `Navigator` et `MaterialPageRoute`. |
| `lib/app/localization/app_strings.dart` | Dictionnaires internes français, anglais et arabe ; méthode de lecture d'une clé selon la locale ; texte traduit des principaux écrans. |
| `lib/app/theme/app_colors.dart` | Palette sémantique : primaire, succès, avertissement, danger et couleurs de support. |
| `lib/app/theme/app_text_theme.dart` | Styles typographiques communs. |
| `lib/app/theme/app_theme.dart` | Construit les thèmes Material 3 clair et sombre : `ColorScheme`, cartes, champs, boutons, navigation et surfaces. |

## 7. Description fichier par fichier — backend technique `lib/core`

| Fichier | Contenu et responsabilité |
|---|---|
| `lib/core/database/app_database.dart` | Déclare les cinq tables Drift, le nom du fichier de base et `schemaVersion = 1`. C'est la source du schéma SQLite. |
| `lib/core/database/app_database.g.dart` | Fichier généré par Drift. Il contient classes de lignes, companions d'insertion/mise à jour, sérialisation JSON, mapping SQL et gestionnaires typés. Ne pas l'éditer manuellement. |
| `lib/core/database/database_provider.dart` | Provider Riverpod singleton de `AppDatabase`; ferme proprement la connexion lors de la destruction du provider. |
| `lib/core/security/password_hasher.dart` | Service Argon2id : création d'un sel aléatoire, dérivation du hash, encodage Base64 URL et comparaison en temps constant. |
| `lib/core/services/photo_storage_service.dart` | Copie les images sélectionnées vers `documents/photos/{anomalyId}`, crée les métadonnées, limite à quatre photos, résout les chemins absolus et nettoie un dossier en cas d'échec. |
| `lib/core/services/backup_service.dart` | Extrait utilisateurs, anomalies, photos et événements, crée un manifeste JSON, ajoute un fichier explicatif et les images, encode un ZIP temporaire puis ouvre le partage Android. |

## 8. Backend complexe : authentification et comptes

### `lib/features/auth/domain`

| Fichier | Contenu et responsabilité |
|---|---|
| `entities/app_user.dart` | Énumérations `UserRole`, `UserStatus`, entité publique `AppUser` et propriétés calculées `isAdmin`/`canApproveAccounts`. Aucun hash n'est exposé au frontend. |
| `entities/created_account.dart` | Résultat de création : utilisateur créé et code de récupération en clair, visible une seule fois. |
| `repositories/auth_repository.dart` | Contrat de toutes les opérations de comptes et de session. Le frontend dépend de ce contrat, pas directement de Drift. |

### `lib/features/auth/data/repositories/local_auth_repository.dart`

Ce fichier est le backend local des comptes.

Fonctions principales :

- `hasAnyUsers()` détermine si l'application doit proposer la création du
  premier administrateur.
- `getCurrentUser()` lit la session puis charge l'utilisateur associé.
- `watchUsers()` expose un flux trié par nom et masque les comptes supprimés.
- `createFirstAdmin()` refuse l'opération dès qu'une ligne utilisateur existe,
  puis crée un administrateur actif.
- `registerTechnician()` crée un technicien en attente d'approbation.
- `_createAccount()` valide les champs, normalise le login, contrôle son
  unicité, calcule deux couples hash/sel, génère les UUID et insère la ligne.
- `login()` vérifie le secret, refuse les statuts non autorisés, remplace la
  session et actualise la dernière connexion dans une transaction.
- `resetPasswordWithRecoveryCode()` vérifie le code, remplace le mot de passe,
  invalide l'ancien code et renvoie un nouveau code de récupération.
- `approveUser()` est autorisé à un administrateur ou un approbateur.
- `grantApproverRole()` et `promoteToAdmin()` exigent un administrateur.
- `deleteAccount()` exige un administrateur, protège le compte connecté et
  interdit la suppression du dernier administrateur actif.
- `_validateAndNormalize()` exige un login simple de 3 à 32 caractères, un nom
  d'au moins 2 caractères et un mot de passe d'au moins 8 caractères.
- `_createRecoveryCode()` produit 16 caractères non ambigus sous la forme
  `XXXX-XXXX-XXXX-XXXX`.
- `_toDomain()` retire les données sensibles avant de transmettre un compte à
  l'interface.

### Sécurité du hachage

`PasswordHasher` utilise Argon2id avec un sel aléatoire de 16 octets, une sortie
de 32 octets, une mémoire de 10 000, deux voies parallèles et une itération.
Le hash et le sel sont enregistrés séparément. À la connexion, le mot de passe
saisi est dérivé avec le sel enregistré, puis comparé octet par octet en temps
constant.

Le code de récupération suit exactement le même mécanisme. L'application ne
peut donc pas relire un ancien mot de passe ou un ancien code.

### `lib/features/auth/presentation`

| Fichier | Contenu et responsabilité |
|---|---|
| `providers/auth_provider.dart` | Assemble base, hasher et repository. `AuthController` maintient `hasUsers/currentUser`, met son état à jour après connexion/déconnexion et expose les actions administratives. `usersProvider` diffuse la liste des comptes. |
| `pages/auth_gate.dart` | Aiguille l'utilisateur vers initialisation, connexion ou application principale. Gère chargement et erreur d'initialisation. |
| `pages/first_admin_page.dart` | Formulaire spécial du tout premier compte ; présente le code de récupération généré. |
| `pages/login_page.dart` | Formulaire de connexion et accès à inscription/récupération. |
| `pages/register_page.dart` | Création d'un technicien en attente ; affiche son code de récupération. |
| `pages/recovery_page.dart` | Réinitialisation par login, code de récupération et nouveau mot de passe ; affiche le nouveau code tournant. |
| `widgets/auth_scaffold.dart` | Mise en page commune aux écrans d'authentification : fond, largeur contrôlée, en-tête et carte. |

## 9. Backend complexe : anomalies

### `lib/features/anomaly/domain`

| Fichier | Contenu et responsabilité |
|---|---|
| `entities/anomaly.dart` | Entité complète `Anomaly`, méthode immuable `copyWith`, entités `AnomalyPhoto` et `AnomalyEvent`. Elle inclut aussi le nom/login du créateur obtenus par jointure. |
| `repositories/anomaly_repository.dart` | Contrat des flux actifs/archivés, détails, historique, création, modification, changement de statut et archivage. |
| `services/anomaly_workflow.dart` | Machine d'état pure. Autorise uniquement `NEW → IN_PROGRESS → RESOLVED → CLOSED`; l'archivage est une action administrateur séparée. |

### `lib/features/anomaly/data/repositories/local_anomaly_repository.dart`

Ce fichier centralise les règles critiques des tickets :

- `watchActive()` fait une jointure externe entre anomalies et utilisateurs,
  exclut `ARCHIVED`, trie par mise à jour décroissante et retourne un flux.
- `watchArchived()` utilise la même jointure, ne garde que `ARCHIVED` et trie
  par date d'archivage.
- La jointure est externe pour qu'une anomalie reste visible même si son
  compte auteur a été supprimé logiquement.
- `watchEvents()` diffuse l'historique du plus récent au plus ancien.
- `getById()` charge l'anomalie, son auteur et ses photos triées.
- `create()` contrôle le maximum de quatre photos et l'identité du créateur,
  puis insère ticket, photos et événement `created` dans une transaction.
- `update()` recharge d'abord la ligne réelle, bloque les statuts fermés,
  contrôle propriétaire/administrateur, met à jour les champs autorisés et
  crée un événement `edited`.
- `changeStatus()` vérifie le propriétaire ou l'administrateur, délègue la
  transition à `AnomalyWorkflow`, renseigne les dates de résolution/clôture et
  journalise le changement dans une transaction.
- `archive()` exige un administrateur et un statut `RESOLVED` ou `CLOSED`. Si
  le statut est `RESOLVED`, un événement de clôture est créé avant l'événement
  d'archivage. L'état final est toujours `ARCHIVED`.
- `_requireOwnerOrAdmin()` applique l'autorisation au niveau du backend, même
  si un bouton frontend était affiché par erreur.
- `_insertEvent()` garantit une trace UUID datée pour toute action importante.
- `_toCompanion()` traduit l'entité métier en insertion Drift.
- `_toDomain()` reconstruit l'entité métier et injecte les informations de
  l'auteur issues de la jointure.

### Transaction de création

```text
copie des photos dans le stockage privé
    ↓
construction de l'entité et de la référence
    ↓
transaction SQLite
    ├── insertion Anomalies
    ├── insertion de 0 à 4 AnomalyPhotos
    └── insertion événement "created"
    ↓
si l'écriture échoue : suppression du dossier de photos
```

Cette compensation évite de laisser des images orphelines quand SQLite refuse
l'insertion.

### `lib/features/anomaly/presentation/providers/anomaly_provider.dart`

Ce fichier relie frontend et backend :

- fournit `AnomalyRepository` et `PhotoStorageService` ;
- expose les flux actifs et archivés ;
- fournit un détail et un historique paramétrés par UUID ;
- définit `CreateAnomalyInput`, objet de transfert du formulaire ;
- `AnomalyActions.create()` génère UUID, date, référence, stocke les photos,
  construit l'entité avec le statut `NEW` et appelle le repository ;
- `changeStatus()`, `update()` et `archive()` récupèrent toujours l'utilisateur
  de la session et invalident le détail mis en cache.

### Fichier sans contenu

`lib/features/anomaly/data/datasources` est un placeholder vide. La source de
données Drift est actuellement appelée directement par le repository ; ce
fichier n'est ni importé ni compilé.

## 10. Backend complexe : recommandations

### Fichiers du domaine

| Fichier | Contenu et responsabilité |
|---|---|
| `lib/features/rules/domain/entities/rule_definition.dart` | Modèle d'une règle : identifiant, catégorie, type, mots-clés positifs/exclus, criticité, recommandation, priorité et activation. Contient aussi le catalogue versionné. |
| `lib/features/rules/domain/entities/rule_match_result.dart` | Résultat du calcul : match, règle, score, criticité et recommandation. Porte le message de repli officiel. |
| `lib/features/rules/domain/entities/reference_catalog.dart` | Modèle des listes de référence affichées dans les formulaires : sites, catégories et équipements. |
| `lib/features/rules/domain/repositories/rule_repository.dart` | Contrat minimal de chargement du catalogue de règles. |
| `lib/features/rules/domain/services/rule_engine.dart` | Algorithme déterministe de normalisation, calcul de score, priorité et seuil. |

### Fichiers de données et providers

| Fichier | Contenu et responsabilité |
|---|---|
| `lib/features/rules/data/repositories/asset_rule_repository.dart` | Charge `rules.json` et `recommendations.json`, valide les versions et types attendus, transforme chaque objet JSON en règle métier et injecte le fallback si nécessaire. |
| `lib/features/rules/data/repositories/asset_reference_repository.dart` | Charge les listes de sites, catégories et équipements depuis leurs assets JSON. |
| `lib/features/rules/presentation/providers/rule_provider.dart` | Providers asynchrones du catalogue, du moteur prêt à calculer et des listes de référence. |

### Algorithme de `RuleEngine.match()`

Pour chaque règle active :

| Condition | Score |
|---|---:|
| catégorie identique | +30 |
| type d'incident identique | +50 |
| mot-clé composé présent | +10 |
| mot-clé simple présent | +4 |
| mot-clé exclu présent | -100 |

La description est passée en minuscules, les accents sont retirés, les signes
sont remplacés par des espaces et les espaces multiples sont réduits. La
meilleure règle est celle qui obtient le score le plus élevé ; à égalité, la
priorité la plus haute gagne. Le seuil minimal est 60.

Sous le seuil, le résultat est :

> Aucune recommandation prédéfinie trouvée. Effectuer un diagnostic manuel.

Le résultat retenu est enregistré avec l'anomalie. Une modification future de
`rules.json` ne change donc pas silencieusement les anciennes recommandations.

## 11. Description fichier par fichier — frontend anomalies

| Fichier | Contenu et comportement |
|---|---|
| `presentation/pages/create_anomaly_page.dart` | Formulaire guidé en trois étapes. Charge les catalogues, valide les champs, recalcule la recommandation, demande les permissions GPS, capture la position, sélectionne jusqu'à quatre photos et envoie `CreateAnomalyInput`. |
| `presentation/pages/edit_anomaly_page.dart` | Préremplit les champs modifiables, recalcule recommandation/criticité avec le moteur et appelle l'action de mise à jour. Le backend revalide statut et permissions. |
| `presentation/pages/anomaly_list_page.dart` | Liste principale réactive avec recherche et filtres ; applique les critères localement et ouvre le détail. |
| `presentation/pages/anomaly_details_page.dart` | Présente auteur, ticket, site, équipement, description, GPS, recommandation, galerie et historique. Calcule les actions visibles selon rôle/propriété/statut : modifier, avancer le statut ou archiver. |
| `presentation/widgets/anomaly_card.dart` | Carte réutilisable d'un ticket : référence, titre, auteur, site, criticité, statut et date. |
| `presentation/widgets/anomaly_status_chip.dart` | Badge coloré associé au statut métier. |
| `presentation/widgets/anomaly_search_bar.dart` | Champ de recherche de la liste. |
| `presentation/widgets/anomaly_filter_bar.dart` | Contrôles de filtre par statut/criticité/catégorie selon la configuration de la page. |
| `presentation/widgets/anomaly_empty_state.dart` | État visuel lorsque la liste ne contient aucun résultat. |

### Fonctionnement GPS du formulaire

`_captureLocation()` vérifie que le service de localisation est actif, contrôle
la permission, la demande si nécessaire, refuse une permission permanente
interdite et récupère position/précision. La date de capture vient de
l'appareil. Le GPS reste optionnel pour permettre la création d'un ticket
lorsqu'il est indisponible.

### Fonctionnement des photos

`_addPhoto()` utilise `image_picker`, bloque la cinquième image et conserve
d'abord les chemins temporaires. Lors de la soumission, les images sont copiées
dans le stockage privé par `PhotoStorageService`. L'ordre choisi devient
`sortOrder`.

## 12. Description fichier par fichier — frontend principal

### `lib/features/home`

| Fichier | Contenu et comportement |
|---|---|
| `presentation/pages/home_shell.dart` | Scaffold connecté : barre supérieure, déconnexion confirmée, `IndexedStack` des quatre sections, bouton flottant de création sur l'onglet Anomalies. |
| `presentation/pages/dashboard_page.dart` | Agrège les flux actifs/archivés en mémoire. Calcule anomalies actives, urgentes, en cours, à archiver, distribution des statuts, volumes par catégorie et trois tickets récents. |
| `presentation/providers/navigation_provider.dart` | Entier Riverpod représentant l'onglet courant. |
| `presentation/widgets/app_bottom_navigation.dart` | Barre Material avec Dashboard, Anomalies, Archives et Paramètres ; modifie `navigationIndexProvider`. |
| `presentation/widgets/app_appbar.dart` | Ancienne AppBar générique. La coque principale construit maintenant directement son AppBar ; ce widget est probablement inutilisé. |
| `presentation/widgets/app_drawer.dart` | Ancien menu latéral minimal, non utilisé par la navigation actuelle. |

Le dashboard ne maintient pas une table statistique séparée. Tous ses KPI sont
dérivés des anomalies à chaque émission des flux. Cette méthode est simple et
cohérente pour le volume d'un projet de stage local.

### `lib/features/archive`

| Fichier | Contenu et comportement |
|---|---|
| `presentation/pages/archive_page.dart` | Observe uniquement les anomalies `ARCHIVED`, affiche compteur, aide, état vide/erreur et cartes ouvrant les détails en lecture. Prend en charge le rafraîchissement. |

### `lib/features/settings`

| Fichier | Contenu et comportement |
|---|---|
| `presentation/providers/app_preferences_provider.dart` | Charge/enregistre `ThemeMode` et `AppLanguage` dans SharedPreferences. Expose les locales `fr`, `en`, `ar`. |
| `presentation/pages/settings_page.dart` | Affiche la session, sépare administrateurs en haut et équipe technique en bas, propose approbation/rôle/succession/suppression selon permissions, thème, langue, règles, export ZIP et accès À propos. |
| `presentation/pages/about_page.dart` | Présentation du projet, fonctionnement hors ligne, technologies, limites et informations de version. |

La promotion d'un successeur utilise deux confirmations :

1. un premier dialogue explique les droits obtenus ;
2. un second dialogue demande une confirmation finale explicite.

La suppression d'un compte demande également confirmation, puis le repository
réapplique toutes les protections. L'interface seule n'est jamais considérée
comme une barrière de sécurité.

### Anciens placeholders de présentation

| Fichier | État |
|---|---|
| `lib/features/exports/presentation/pages/export_page.dart` | Ancien écran placeholder. L'export réel est maintenant déclenché depuis Paramètres. |
| `lib/features/history/presentation/pages/history_page.dart` | Ancien écran placeholder. L'historique réel est intégré au détail de chaque anomalie. |

## 13. Description fichier par fichier — éléments partagés

| Fichier | Contenu et responsabilité |
|---|---|
| `lib/shared/enums/anomaly_status.dart` | Cinq statuts, valeurs SQLite, libellés et conversion depuis la base. |
| `lib/shared/enums/criticality.dart` | `UNKNOWN`, `LOW`, `MEDIUM`, `HIGH`, `CRITICAL`, libellés et conversion. |
| `lib/shared/enums/category.dart` | Ancienne énumération de catégories. Les catégories actives viennent surtout de JSON ; vérifier son usage avant extension. |
| `lib/shared/components/buttons/primary_button.dart` | Bouton principal générique avec état de chargement. |
| `lib/shared/components/cards/app_card.dart` | Habillage de carte commun. |
| `lib/shared/components/text_fields/app_text_field.dart` | Champ de texte commun avec options de validation et de saisie. |

Ces composants génériques coexistent avec plusieurs widgets Material écrits
directement dans les pages. Ils peuvent servir lors d'une harmonisation future,
mais ne constituent pas actuellement une bibliothèque de design complète.

## 14. Fichiers métier JSON

| Fichier | Contenu |
|---|---|
| `assets/config/categories.json` | Version et 13 catégories proposées au formulaire. |
| `assets/config/sites.json` | Version et 11 sites de référence, avec possibilité de site personnalisé selon l'interface. |
| `assets/config/equipment_types.json` | Version et 12 familles d'équipements. |
| `assets/config/rules.json` | Schéma 1, version métier et 20 cas de panne. Chaque cas porte identifiant, titre, catégorie, incident, mots-clés, exclusions, criticité, recommandation, priorité et activation. |
| `assets/config/recommendations.json` | Message de repli général et notice indiquant qu'une recommandation ne remplace pas le diagnostic du technicien. |

Ces fichiers sont déclarés dans `pubspec.yaml` et intégrés à l'APK. Ils sont
lisibles avec `rootBundle`, mais ne sont pas modifiables par un utilisateur
depuis l'application.

## 15. Matrice des droits

| Action | Technicien | Approbateur | Administrateur |
|---|:---:|:---:|:---:|
| Voir toutes les anomalies | Oui | Oui | Oui |
| Créer une anomalie | Oui | Oui | Oui |
| Modifier sa propre anomalie ouverte | Oui | Oui | Oui |
| Modifier l'anomalie ouverte d'un autre compte | Non | Non | Oui |
| Avancer sa propre anomalie | Oui | Oui | Oui |
| Approuver un compte en attente | Non | Oui | Oui |
| Désigner un approbateur | Non | Non | Oui |
| Promouvoir un administrateur | Non | Non | Oui |
| Supprimer logiquement un compte | Non | Non | Oui |
| Archiver une anomalie résolue/clôturée | Non | Non | Oui |
| Exporter la sauvegarde | Non | Non | Oui |

## 16. Sauvegarde ZIP

`BackupService.exportAndShare()` :

1. charge les quatre ensembles utiles : comptes, anomalies, photos et
   événements ;
2. sérialise les lignes Drift dans `smart_anomaly_backup.json` ;
3. ajoute version du format, version du schéma et date UTC ;
4. ajoute `LISEZ-MOI.txt` avec compteurs et instructions ;
5. recherche chaque photo dans le répertoire documents privé ;
6. conserve son chemin relatif dans le ZIP ;
7. encode `smart-anomaly-AAAAMMJJ-HHMM.zip` dans le dossier temporaire ;
8. transmet le fichier à la feuille de partage Android.

Le ZIP peut être ouvert par un gestionnaire de fichiers de téléphone. Il s'agit
d'un export consultable et transportable, pas d'une fonction de restauration.
Les hashes des comptes font partie du manifeste ; la sauvegarde doit donc être
conservée comme une donnée sensible.

## 17. Fichiers Android

| Fichier | Contenu et responsabilité |
|---|---|
| `android/app/build.gradle.kts` | Configuration du module : identifiant, SDK Flutter, Java/Kotlin 17 et signature debug provisoire du build release. |
| `android/build.gradle.kts` | Configuration Gradle commune du projet Android. |
| `android/settings.gradle.kts` | Charge les plugins Flutter/Android/Kotlin et inclut le module `app`. |
| `android/gradle.properties` | Options mémoire/AndroidX/Gradle du build. |
| `android/gradle/wrapper/gradle-wrapper.properties` | Version de distribution Gradle. |
| `android/app/src/main/AndroidManifest.xml` | Nom de l'app, activité de lancement et permissions caméra, position fine et position approximative. |
| `android/app/src/debug/AndroidManifest.xml` | Autorisations/configuration complémentaires du build debug Flutter. |
| `android/app/src/profile/AndroidManifest.xml` | Configuration du build profile Flutter. |
| `android/app/src/main/kotlin/com/example/smart_anomaly_manager/MainActivity.kt` | Activité Android minimale qui héberge le moteur Flutter. Toute la logique métier reste en Dart. |
| `android/app/src/main/res/drawable/launch_background.xml` | Fond de lancement Android ancien niveau d'API. |
| `android/app/src/main/res/drawable-v21/launch_background.xml` | Variante de fond de lancement pour API 21 et plus. |
| `android/app/src/main/res/values/styles.xml` | Thèmes de lancement et thème normal clair. |
| `android/app/src/main/res/values-night/styles.xml` | Variante sombre des styles Android. |
| `android/app/src/main/res/mipmap-*/ic_launcher.png` | Cinq résolutions de l'icône de lancement (`mdpi` à `xxxhdpi`). |

Avant une distribution officielle, il faut remplacer
`com.example.smart_anomaly_manager` par un identifiant définitif et créer une
clé de signature release privée.

## 18. Fichiers des autres plateformes Flutter

Le dépôt contient les squelettes générés par `flutter create` pour iOS, web,
Linux, macOS et Windows. Le produit décidé est Android ; ces fichiers ne sont
pas utilisés pour construire l'APK actuel.

### iOS

- `ios/Flutter/AppFrameworkInfo.plist` décrit le framework Flutter.
- `ios/Flutter/Debug.xcconfig` et `Release.xcconfig` configurent les builds.
- `ios/Runner/AppDelegate.swift` et `SceneDelegate.swift` démarrent Flutter.
- `ios/Runner/Info.plist` porte les métadonnées iOS.
- `ios/Runner/Runner-Bridging-Header.h` permet le pont Objective-C/Swift.
- `ios/Runner/Base.lproj/LaunchScreen.storyboard` et `Main.storyboard`
  décrivent les écrans natifs de démarrage.
- `ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json` indexe les
  différentes images `Icon-App-*.png`.
- `ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json`, son
  `README.md` et les trois `LaunchImage*.png` décrivent l'image de lancement.
- Les fichiers sous `ios/Runner.xcodeproj/` et `ios/Runner.xcworkspace/`
  décrivent projet, workspace, schéma et réglages Xcode.
- `ios/RunnerTests/RunnerTests.swift` est le squelette de tests natifs.

### Web

- `web/index.html` est la page hôte Flutter web.
- `web/manifest.json` décrit la PWA.
- `web/favicon.png` est le favicon.
- `web/icons/Icon-192.png`, `Icon-512.png`, `Icon-maskable-192.png` et
  `Icon-maskable-512.png` sont les icônes PWA.

La présence de ces fichiers ne transforme pas la base locale en base partagée.
Une version web aurait besoin d'une stratégie différente pour Drift, fichiers,
GPS, sauvegarde et synchronisation.

### Linux

- `linux/CMakeLists.txt` orchestre la compilation.
- `linux/flutter/CMakeLists.txt`, `generated_plugins.cmake`,
  `generated_plugin_registrant.cc` et `.h` intègrent Flutter et ses plugins.
- `linux/runner/CMakeLists.txt`, `main.cc`, `my_application.cc` et
  `my_application.h` constituent le runner natif.

### macOS

- `macos/Flutter/Flutter-Debug.xcconfig`,
  `Flutter-Release.xcconfig` et `GeneratedPluginRegistrant.swift` configurent
  Flutter et ses plugins.
- `macos/Runner/AppDelegate.swift` et `MainFlutterWindow.swift` démarrent
  l'application.
- `macos/Runner/Info.plist`, `DebugProfile.entitlements` et
  `Release.entitlements` décrivent identité et permissions.
- `macos/Runner/Configs/AppInfo.xcconfig`, `Debug.xcconfig`,
  `Release.xcconfig` et `Warnings.xcconfig` portent les réglages de build.
- `macos/Runner/Base.lproj/MainMenu.xib` décrit le menu natif.
- `macos/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json` et les
  images `app_icon_16.png` à `app_icon_1024.png` forment l'icône.
- Les fichiers `macos/Runner.xcodeproj/` et `Runner.xcworkspace/` décrivent le
  projet, le workspace et le schéma Xcode.
- `macos/RunnerTests/RunnerTests.swift` est le squelette de tests natifs.

### Windows

- `windows/CMakeLists.txt` et les deux `CMakeLists.txt` sous `flutter/` et
  `runner/` pilotent la compilation.
- `windows/flutter/generated_plugin_registrant.cc`, `.h` et
  `generated_plugins.cmake` enregistrent les plugins.
- `windows/runner/main.cpp` est le point d'entrée natif.
- `flutter_window.cpp/.h` relient la fenêtre au moteur Flutter.
- `win32_window.cpp/.h` encapsulent la fenêtre Win32.
- `utils.cpp/.h` contiennent des utilitaires natifs.
- `Runner.rc`, `resource.h`, `runner.exe.manifest` et
  `resources/app_icon.ico` portent ressources, métadonnées et icône Windows.

## 19. Tests automatisés

| Fichier | Ce qu'il vérifie |
|---|---|
| `test/core/database/app_database_test.dart` | Création de la base Drift de test et opérations fondamentales du schéma. |
| `test/features/auth/local_auth_repository_test.dart` | Premier admin, comptes en attente, approbation, connexion, récupération, rôles et protections de suppression. |
| `test/features/anomaly/local_anomaly_repository_test.dart` | Création, auteur, modifications autorisées/interdites, transitions, audit et archivage. |
| `test/features/rules/asset_rule_repository_test.dart` | Lecture et validation des vrais assets JSON. |
| `test/features/rules/rule_engine_test.dart` | Score, priorité, normalisation, exclusions et fallback. |
| `test/features/settings/app_preferences_provider_test.dart` | Persistance et rechargement du thème et de la langue. |
| `test/widget_test.dart` | Démarrage de l'interface et comportement initial principal. |

Les commandes de validation sont :

```powershell
flutter analyze
flutter test
flutter build apk --debug
```

## 20. Répartition frontend/backend par opération

### Connexion

```text
LoginPage
→ AuthController.login
→ LocalAuthRepository.login
→ PasswordHasher.verify
→ transaction AppSessions + Users.lastLoginAtUtc
→ AuthSnapshot.currentUser
→ AuthGate affiche HomeShellPage
```

### Création d'une anomalie

```text
CreateAnomalyPage
→ RuleEngine.match + Geolocator + ImagePicker
→ AnomalyActions.create
→ PhotoStorageService.storePhotos
→ LocalAnomalyRepository.create
→ transaction Anomalies + Photos + Event
→ flux Drift
→ liste et dashboard actualisés
```

### Archivage

```text
AnomalyDetailsPage vérifie l'affichage du bouton
→ AnomalyActions.archive
→ LocalAnomalyRepository vérifie à nouveau admin + statut
→ transaction de clôture éventuelle + archivage + événements
→ l'élément quitte watchActive et apparaît dans watchArchived
```

## 21. Points forts de l'architecture actuelle

- Les permissions importantes sont vérifiées dans les repositories, pas
  seulement dans l'interface.
- Les mots de passe et codes de récupération ne sont jamais stockés en clair.
- Les écritures liées sont transactionnelles.
- Les photos sont compensées en cas d'échec de création.
- Le moteur de règles est déterministe, versionnable et testable hors UI.
- L'auteur reste traçable après suppression logique de son compte.
- Les flux Drift évitent une actualisation manuelle complexe.
- Les objets du domaine ne contiennent pas les hashes d'authentification.

## 22. Limites et recommandations techniques

1. **Pas de partage multi-appareil.** Toutes les données appartiennent à une
   installation. Pour synchroniser plusieurs téléphones, il faudrait ajouter
   une API et une base centrale ; Spring Boot deviendrait alors pertinent.
2. **Pas de clés étrangères SQLite.** Ajouter des références Drift et des
   stratégies de migration renforcerait l'intégrité.
3. **Schéma version 1.** Toute évolution de table devra augmenter
   `schemaVersion` et fournir une migration testée.
4. **Signature release provisoire.** Le build release utilise actuellement la
   clé debug.
5. **Identifiant Android d'exemple.** Remplacer `com.example...`.
6. **Export sans restauration.** Le ZIP est exploitable humainement mais ne
   peut pas réinjecter les données dans l'application.
7. **Secrets dans la sauvegarde.** Même hachés, ils rendent le ZIP sensible.
   Une future version pourrait chiffrer l'archive avec un mot de passe.
8. **Localisation partielle.** L'interface principale utilise trois langues,
   mais plusieurs libellés métier et données JSON restent en français.
9. **Fichiers historiques inutilisés.** Les placeholders vides, anciens écrans
   export/historique et anciens widgets de navigation peuvent être supprimés
   après une vérification finale des imports.
10. **Charge du dashboard.** Le calcul en mémoire convient au stage. Pour des
    dizaines de milliers de tickets, utiliser des requêtes d'agrégation SQL.

## 23. Faut-il remplacer Dart par Java/Spring Boot ?

Non pour le périmètre actuel. Flutter et Dart conviennent mieux à une
application Android locale :

- une seule base de code pour interface et logique ;
- SQLite/Drift fonctionne directement sur le téléphone ;
- aucun serveur à installer, démarrer ou administrer ;
- fonctionnement hors ligne naturel ;
- accès direct à la caméra, au GPS et aux fichiers.

Spring Boot n'est pas un remplacement du frontend Flutter. Ce serait un backend
serveur complémentaire. Il devient conseillé uniquement si le besoin change :

- comptes communs entre plusieurs appareils ;
- anomalies visibles en temps réel sur plusieurs téléphones ou PC ;
- administration centralisée ;
- sauvegarde serveur ;
- notifications distantes ;
- API pour d'autres systèmes.

Dans ce futur scénario, Flutter pourrait rester le frontend Android et appeler
une API Spring Boot/Java. Pour le projet de stage actuel, l'ajout de Spring Boot
augmenterait fortement la complexité sans améliorer le fonctionnement local
demandé.

