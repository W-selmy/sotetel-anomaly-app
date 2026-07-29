# Smart Anomaly Manager

## État de réalisation au 29 juillet 2026

Le socle décrit dans ce guide est maintenant implémenté dans le dépôt :

- base locale Drift et historique des actions ;
- comptes, approbation, rôles, Argon2id et récupération de mot de passe ;
- suppression logique des comptes par un administrateur, avec protection du
  compte courant et conservation de l’auteur des anomalies ;
- formulaire d’anomalie, GPS, quatre photos maximum et date automatique ;
- moteur de recommandation JSON avec criticité et message de repli ;
- workflow complet, modification contrôlée et archives ;
- dashboard opérationnel alimenté par les données locales ;
- export ZIP des comptes, anomalies, événements et photos ;
- interface Material 3 en français.
- thèmes clair/sombre, langues française, anglaise et arabe, et écran À propos.

Validation : `flutter analyze` sans erreur, 15 tests automatisés réussis et
APK debug Android construit avec succès.

## Guide de réalisation Android, hors ligne et pas à pas

Version du guide : 29 juillet 2026  
Périmètre : application Android locale, sans backend et sans synchronisation entre appareils

---

## 1. Décision produit finale

Smart Anomaly Manager est une application Android destinée aux techniciens terrain. Elle permet à plusieurs utilisateurs de créer un compte sur un même appareil, de se connecter, de déclarer une panne, de consulter les anomalies enregistrées localement et de suivre leur traitement.

Toutes les données restent dans le stockage privé du téléphone :

- comptes utilisateurs ;
- mots de passe hashés ;
- anomalies ;
- historique ;
- photos ;
- coordonnées GPS ;
- règles de classification ;
- recommandations ;
- sauvegardes.

Il n'y a pas de serveur, pas de cloud et pas de partage entre plusieurs téléphones.

### Conséquence importante

Les comptes et données appartiennent à une installation précise de l'application. Une désinstallation ou une perte du téléphone peut supprimer toutes les données. L'application fournit un export ZIP consultable et partageable, mais ne propose plus de restauration dans l'application.

---

## 2. Fonctionnement métier retenu

### 2.1 Comptes locaux

1. Au premier lancement, la base ne contient aucun compte.
2. Le premier compte créé devient automatiquement administrateur.
3. Les comptes suivants sont créés avec le statut `pending`.
4. Un administrateur ou un approbateur active les nouveaux comptes.
5. Tous les comptes actifs peuvent consulter toutes les anomalies de l'appareil.
6. Un administrateur peut promouvoir un autre utilisateur comme administrateur successeur.
7. Le dernier administrateur actif ne peut jamais être supprimé ou rétrogradé.

### 2.2 Création d'une anomalie

Un technicien connecté remplit un formulaire guidé :

1. site et équipement ;
2. type de panne et description ;
3. localisation GPS ;
4. photos, avec un maximum de quatre ;
5. recommandation calculée ;
6. vérification et enregistrement.

La date et l'heure sont générées automatiquement par l'appareil. Elles ne sont pas saisies manuellement.

### 2.3 Moteur de recommandations

Le moteur fonctionne localement, sans intelligence artificielle et sans Internet. Il utilise :

- le type d'incident sélectionné ;
- la catégorie ;
- les mots-clés présents dans la description ;
- les règles enregistrées dans un fichier JSON versionné.

Il retourne :

- une criticité unique ;
- une recommandation textuelle ;
- l'identifiant de la règle appliquée ;
- un score de correspondance interne.

Si aucune règle ne correspond, l'interface affiche :

> Aucune recommandation prédéfinie trouvée. Effectuer un diagnostic manuel.

### 2.4 Cycle de vie

```text
NEW -> IN_PROGRESS -> RESOLVED -> CLOSED -> ARCHIVED
```

Règles :

- une nouvelle anomalie commence à `NEW` ;
- une anomalie `CLOSED` n'est plus modifiable ;
- l'action visible dans le menu principal doit s'appeler `Archiver`, pas `Supprimer` ;
- seuls les administrateurs peuvent archiver une anomalie clôturée ;
- une anomalie archivée reste lisible avec ses photos et son historique ;
- une suppression définitive ne fait pas partie du MVP.

Si l'administrateur archive directement une anomalie `RESOLVED`, l'application doit effectuer dans une seule transaction :

1. passage de `RESOLVED` à `CLOSED` ;
2. ajout d'un événement d'historique ;
3. passage de `CLOSED` à `ARCHIVED` ;
4. ajout d'un second événement d'historique.

---

## 3. Audit du dépôt actuel

### 3.1 État général

Le dépôt est un squelette de prototype. La structure feature-first existe, mais l'application n'est pas encore fonctionnelle.

Constats confirmés :

- le projet ne compile pas dans son état actuel ;
- le routeur importe un dashboard depuis un chemin inexistant ;
- le Home Shell importe un fichier d'historique mal orthographié ;
- `AppDatabase` est vide ;
- l'initialisation de la base est commentée ;
- le repository réel n'implémente pas le contrat du domaine ;
- l'application utilise uniquement un repository en mémoire ;
- le test généré référence une ancienne classe `MyApp` inexistante ;
- 15 fichiers Dart métier sont vides ;
- les cinq fichiers JSON de configuration sont vides ;
- les fichiers présents dans `docs/` sont vides ;
- les permissions Android de localisation et de caméra ne sont pas configurées ;
- l'identifiant Android utilise encore `com.example`.

### 3.2 Avancement réaliste

| Domaine | État estimé |
|---|---:|
| Structure des dossiers | 70 % |
| Thème de base | 40 % |
| Navigation | 20 % |
| Authentification locale | 0 % |
| Modèle métier | 25 % |
| Base locale | 5 % |
| Liste des anomalies | 15 % |
| Création et modification | 0 % |
| Moteur de recommandations | 0 % |
| GPS et photos | 0 % |
| Historique et archivage | 0 % |
| Dashboard | 5 % |
| Sauvegarde | 0 % |
| Tests utiles | 0 % |

Avancement fonctionnel global estimé : **10 à 15 %**.

### 3.3 Dette à supprimer immédiatement

- Supprimer ou déplacer les dossiers vides situés hors de `lib/` : `app/`, `database/` et `shared/`.
- Renommer `histtory_page.dart` en `history_page.dart`.
- Corriger l'import du dashboard.
- Retirer le test de compteur généré par Flutter.
- Ne pas conserver simultanément un faux repository et une implémentation réelle sans mécanisme explicite de configuration.
- Ne jamais modifier manuellement `*.g.dart`.

---

## 4. Choix techniques recommandés

### 4.1 Framework et langage

Conserver :

- Flutter ;
- Dart ;
- Material 3 ;
- Riverpod ;
- GoRouter ;
- `freezed` et `json_serializable` pour les objets immuables et le JSON ;
- `geolocator` pour le GPS ;
- `image_picker` pour les photos ;
- `uuid` pour les identifiants.

Flutter et Dart sont adaptés à une application Android riche, locale et basée sur des formulaires.

### 4.2 Base locale

Recommandation : remplacer l'ancien Isar par **Drift/SQLite** avant d'implémenter davantage de fonctionnalités.

Raisons :

- le modèle est relationnel ;
- une anomalie possède plusieurs photos et plusieurs événements ;
- les comptes et permissions sont liés aux actions ;
- les statistiques utilisent des agrégations ;
- l'historique exige des transactions ;
- les migrations de schéma doivent être contrôlées ;
- le dashboard profite de requêtes réactives.

Packages à prévoir :

```yaml
dependencies:
  drift:
  drift_flutter:
  path_provider:
  cryptography:

dev_dependencies:
  drift_dev:
  build_runner:
```

La version exacte doit être choisie et verrouillée lors de l'implémentation.

### 4.3 Gestion d'état

Utiliser Riverpod pour :

- la session connectée ;
- l'utilisateur courant ;
- les repositories ;
- les listes réactives ;
- les filtres partagés ;
- les états asynchrones ;
- les statistiques du dashboard.

Ne pas utiliser Riverpod pour chaque champ de texte local. Les formulaires doivent utiliser un `Form`, des contrôleurs locaux et un provider uniquement pour orchestrer la soumission.

Préférer `Notifier` et `AsyncNotifier` aux simples `FutureProvider` lorsque l'écran doit créer, modifier ou rafraîchir des données.

### 4.4 Navigation

GoRouter doit gérer :

- redirection vers l'initialisation si aucun compte n'existe ;
- redirection vers la connexion si aucune session n'est ouverte ;
- protection des pages administratives ;
- routes de détail avec identifiant ;
- retour cohérent après création ou archivage.

### 4.5 Sécurité locale

La sécurité locale protège surtout contre une consultation accidentelle. Une personne contrôlant complètement le téléphone peut toujours contourner une application locale.

Exigences minimales :

- hash lent du mot de passe avec sel unique ;
- aucun mot de passe ou code de récupération dans les logs ;
- session expirée après une période d'inactivité configurable ;
- verrouillage temporaire après plusieurs échecs ;
- code de récupération généré une seule fois ;
- hash du code de récupération dans la base ;
- stockage de la base et des photos dans le répertoire privé Android ;
- aucune donnée sensible dans `SharedPreferences`.

---

## 5. Architecture cible

```text
lib/
|-- main.dart
|-- app/
|   |-- app.dart
|   |-- bootstrap.dart
|   |-- config/
|   |-- router/
|   `-- theme/
|-- core/
|   |-- database/
|   |-- errors/
|   |-- result/
|   |-- security/
|   |-- services/
|   `-- utils/
|-- shared/
|   |-- components/
|   |-- dialogs/
|   |-- enums/
|   |-- formatters/
|   `-- validators/
`-- features/
    |-- auth/
    |   |-- data/
    |   |-- domain/
    |   `-- presentation/
    |-- anomaly/
    |   |-- data/
    |   |-- domain/
    |   `-- presentation/
    |-- rules/
    |   |-- data/
    |   |-- domain/
    |   `-- presentation/
    |-- dashboard/
    |   |-- domain/
    |   `-- presentation/
    |-- archive/
    |   |-- domain/
    |   `-- presentation/
    |-- backup/
    |   |-- data/
    |   `-- presentation/
    `-- settings/
        |-- domain/
        `-- presentation/
```

### Règle de dépendance

```text
presentation -> domain <- data
```

- `presentation` dépend du domaine ;
- `data` implémente les interfaces du domaine ;
- le domaine ne dépend ni de Flutter, ni de Drift, ni d'Android ;
- l'interface ne doit jamais exécuter directement une requête SQLite.

### Pragmatism

Ne pas créer une abstraction vide uniquement pour respecter un dessin d'architecture. Une classe doit avoir une responsabilité réelle et être testable.

---

## 6. Modèle de données

### 6.1 User

| Champ | Type | Règle |
|---|---|---|
| `id` | String UUID | clé métier |
| `loginId` | String | unique, normalisé |
| `displayName` | String | obligatoire |
| `passwordHash` | String | jamais exposé à l'UI |
| `passwordSalt` | String | unique |
| `recoveryCodeHash` | String | nullable après usage |
| `role` | Enum | admin, approver, technician |
| `status` | Enum | pending, active, disabled |
| `createdAtUtc` | DateTime | généré par l'appareil |
| `approvedAtUtc` | DateTime? | nullable |
| `approvedByUserId` | String? | nullable |
| `lastLoginAtUtc` | DateTime? | nullable |

### 6.2 AppSession

| Champ | Type | Règle |
|---|---|---|
| `id` | int | une session active au maximum |
| `userId` | String | utilisateur connecté |
| `createdAtUtc` | DateTime | début |
| `lastActivityAtUtc` | DateTime | expiration locale |

### 6.3 Anomaly

| Champ | Type | Règle |
|---|---|---|
| `id` | String UUID | immutable |
| `reference` | String | lisible, unique |
| `createdByUserId` | String | obligatoire |
| `siteId` | String | obligatoire |
| `customSiteName` | String? | si site = autre |
| `equipmentType` | String? | nullable |
| `equipmentCode` | String? | nullable |
| `title` | String | obligatoire |
| `description` | String | obligatoire |
| `category` | Enum/String contrôlé | obligatoire |
| `incidentType` | String | obligatoire |
| `criticality` | Enum | calculée |
| `status` | Enum | NEW par défaut |
| `recommendation` | String? | copie affichée |
| `matchedRuleId` | String? | traçabilité |
| `matchScore` | double? | diagnostic interne |
| `latitude` | double? | nullable |
| `longitude` | double? | nullable |
| `locationAccuracy` | double? | nullable |
| `locationCapturedAtUtc` | DateTime? | nullable |
| `occurredAtUtc` | DateTime | heure de l'appareil |
| `createdAtUtc` | DateTime | heure d'enregistrement |
| `updatedAtUtc` | DateTime | dernière modification |
| `resolvedAtUtc` | DateTime? | transition |
| `closedAtUtc` | DateTime? | transition |
| `archivedAtUtc` | DateTime? | transition |
| `archivedByUserId` | String? | administrateur |

### 6.4 AnomalyPhoto

| Champ | Type | Règle |
|---|---|---|
| `id` | String UUID | clé |
| `anomalyId` | String | parent |
| `relativePath` | String | chemin privé relatif |
| `capturedAtUtc` | DateTime | date |
| `sortOrder` | int | 0 à 3 |
| `sizeBytes` | int | contrôle |
| `sha256` | String? | intégrité facultative |

Ne jamais conserver uniquement le chemin temporaire fourni par `image_picker`. Copier la photo vers un répertoire contrôlé par l'application avant de valider la transaction.

### 6.5 AnomalyEvent

L'historique est append-only : un événement ajouté n'est jamais modifié.

| Champ | Type |
|---|---|
| `id` | String UUID |
| `anomalyId` | String |
| `actorUserId` | String |
| `eventType` | Enum |
| `oldStatus` | Enum? |
| `newStatus` | Enum? |
| `summary` | String |
| `metadataJson` | String? |
| `createdAtUtc` | DateTime |

Types possibles :

- created ;
- edited ;
- statusChanged ;
- recommendationAssigned ;
- photoAdded ;
- photoRemoved ;
- archived ;
- restoredFromBackup.

### 6.6 RuleDefinition

Les règles restent dans un fichier JSON. La base peut conserver la version active et la date de chargement.

Champs :

- `id` ;
- `title` ;
- `category` ;
- `incidentType` ;
- `keywords` ;
- `excludedKeywords` ;
- `criticality` ;
- `recommendation` ;
- `priority` ;
- `enabled`.

---

## 7. Permissions

| Action | Technician | Approver | Admin |
|---|:---:|:---:|:---:|
| Lire toutes les anomalies | Oui | Oui | Oui |
| Créer une anomalie | Oui | Oui | Oui |
| Modifier sa propre anomalie non clôturée | Oui | Oui | Oui |
| Modifier une anomalie d'un autre utilisateur | Non | Non | Oui |
| Changer le statut de sa propre anomalie | Oui | Oui | Oui |
| Approuver un compte | Non | Oui | Oui |
| Promouvoir un administrateur | Non | Non | Oui |
| Archiver une anomalie clôturée | Non | Non | Oui |
| Exporter une sauvegarde complète | Non | Non | Oui |
| Restaurer une sauvegarde | Non disponible | Non disponible | Non disponible |

Toute vérification doit exister dans le domaine ou le service métier, pas seulement en masquant un bouton.

---

## 8. Moteur de règles

### 8.1 Limites du document d'incidents

Le document Word fournit :

- 13 catégories, option `Autre` comprise ;
- des exemples de pannes ;
- des niveaux indicatifs ;
- 11 listes de mots-clés.

Avant conversion :

- ajouter les mots-clés d'`Équipement actif` ;
- décider si DNS est une catégorie ou un sous-type de `Réseau / Transmission` ;
- transformer chaque intervalle de criticité en valeurs précises par panne ;
- ajouter une recommandation validée à chaque règle ;
- laisser `Autre` sans classification automatique.

### 8.2 Schéma JSON

```json
{
  "schemaVersion": 1,
  "rulesVersion": "2026.07.1",
  "rules": [
    {
      "id": "ELEC_SHORT_CIRCUIT_001",
      "title": "Court-circuit",
      "category": "ELECTRICAL",
      "incidentType": "SHORT_CIRCUIT",
      "keywords": [
        "court-circuit",
        "étincelle",
        "câble brûlé"
      ],
      "excludedKeywords": [],
      "criticality": "CRITICAL",
      "recommendation": null,
      "priority": 100,
      "enabled": true
    }
  ]
}
```

### 8.3 Normalisation

Avant la recherche :

1. convertir en minuscules ;
2. supprimer les accents pour la comparaison ;
3. normaliser les espaces ;
4. retirer la ponctuation non significative ;
5. conserver le texte original pour l'affichage ;
6. rechercher d'abord les expressions composées, puis les mots simples.

### 8.4 Score recommandé

Exemple simple et déterministe :

```text
+50 si le type d'incident est identique
+30 si la catégorie est identique
+10 par expression composée trouvée
+4 par mot-clé simple trouvé
-100 si un mot-clé exclu est présent
```

La règle gagnante :

- doit dépasser un seuil, par exemple 60 ;
- possède le score le plus élevé ;
- utilise `priority` pour départager une égalité.

Le moteur doit retourner un objet explicite :

```dart
RuleMatchResult(
  matched: true,
  ruleId: 'ELEC_SHORT_CIRCUIT_001',
  score: 94,
  criticality: Criticality.critical,
  recommendation: null,
)
```

### 8.5 Sécurité des recommandations

Les recommandations électriques, de sécurité ou liées aux équipements actifs doivent être validées par un encadrant technique. L'application ne doit pas inventer une procédure dangereuse.

---

## 9. Direction visuelle professionnelle

### 9.1 Principes

- Material 3 ;
- interface claire en lumière naturelle ;
- une action principale évidente par écran ;
- densité modérée ;
- informations critiques visibles sans ouvrir le détail ;
- aucun écran vide sans explication ;
- animations discrètes, entre 150 et 250 ms ;
- cibles tactiles d'au moins 48 dp ;
- support du grand texte Android.

### 9.2 Palette proposée

| Rôle | Couleur |
|---|---|
| Primary | `#155EEF` |
| Primary dark | `#1849A9` |
| Secondary | `#0E9384` |
| Background | `#F5F7FB` |
| Surface | `#FFFFFF` |
| Text primary | `#101828` |
| Text secondary | `#667085` |
| Border | `#E4E7EC` |
| Success | `#17B26A` |
| Warning | `#F79009` |
| Error | `#D92D20` |
| Info | `#2E90FA` |

La criticité ne doit jamais être communiquée uniquement par couleur. Toujours afficher une icône et un libellé.

### 9.3 Échelle d'espacement

Utiliser une grille de 4 dp :

```text
4, 8, 12, 16, 24, 32, 40, 48
```

Standards :

- padding d'écran : 16 dp ;
- espace entre sections : 24 dp ;
- rayon de carte : 16 dp ;
- rayon de bouton : 12 dp ;
- hauteur de champ : minimum 56 dp ;
- hauteur de bouton principal : minimum 52 dp.

### 9.4 Typographie

Utiliser la police système Android ou Inter si elle est embarquée correctement.

Échelle :

- display small : 32/40, bold ;
- headline medium : 24/32, semibold ;
- title large : 20/28, semibold ;
- title medium : 16/24, semibold ;
- body large : 16/24 ;
- body medium : 14/20 ;
- label large : 14/20, semibold ;
- label small : 12/16.

### 9.5 Composants partagés

Créer et documenter :

- `AppScaffold` ;
- `AppTopBar` ;
- `PrimaryButton` ;
- `SecondaryButton` ;
- `AppTextField` ;
- `AppDropdownField` ;
- `MetricCard` ;
- `AnomalyCard` ;
- `StatusChip` ;
- `CriticalityBadge` ;
- `EmptyState` ;
- `ErrorState` ;
- `LoadingSkeleton` ;
- `ConfirmationSheet` ;
- `PhotoPickerTile` ;
- `TimelineEventTile`.

Chaque composant doit avoir un état normal, désactivé, chargement et erreur lorsque cela s'applique.

---

## 10. Navigation mobile

Navigation principale recommandée :

1. Dashboard ;
2. Anomalies ;
3. Archives ;
4. Paramètres.

Une FAB centrale ou flottante permet de créer une anomalie.

Les comptes en attente, la gestion des utilisateurs et la sauvegarde sont accessibles depuis Paramètres selon les permissions.

Routes proposées :

```text
/bootstrap
/onboarding/admin
/login
/dashboard
/anomalies
/anomalies/new
/anomalies/:id
/anomalies/:id/edit
/archives
/settings
/settings/profile
/settings/users
/settings/backup
```

---

## 11. Écrans

### 11.1 Bootstrap

Responsabilités :

- initialiser la base ;
- valider les migrations ;
- copier les règles par défaut si nécessaire ;
- vérifier la session ;
- détecter si un administrateur existe ;
- rediriger sans afficher brièvement un mauvais écran.

### 11.2 Premier administrateur

Écran simple avec :

- identifiant ;
- nom affiché ;
- mot de passe ;
- confirmation ;
- indicateur de robustesse ;
- acceptation de la responsabilité de sauvegarde.

Après création :

- générer le code de récupération ;
- l'afficher une seule fois ;
- demander confirmation qu'il a été sauvegardé.

### 11.3 Connexion

- identifiant ;
- mot de passe ;
- bouton afficher/masquer ;
- message clair si le compte est en attente ;
- récupération locale ;
- limitation après échecs répétés.

### 11.4 Dashboard

Voir la section dédiée.

### 11.5 Liste des anomalies

- barre de recherche ;
- filtres sous forme de chips ;
- tri ;
- compteur de résultats ;
- cartes compactes ;
- actualisation ;
- état vide ;
- accès rapide à la création.

Chaque carte affiche :

- référence ;
- titre ;
- site ;
- statut ;
- criticité ;
- date ;
- indicateur photo ;
- catégorie.

### 11.6 Formulaire de création

Utiliser quatre étapes courtes plutôt qu'un formulaire très long.

#### Étape 1 - Contexte

- site prédéfini ;
- option Autre ;
- nom de site personnalisé ;
- type et code équipement.

#### Étape 2 - Incident

- titre ;
- catégorie ;
- type d'incident ;
- description ;
- compteur de caractères.

#### Étape 3 - Preuves

- localisation ;
- précision ;
- maximum quatre photos ;
- aperçu et suppression avant validation.

#### Étape 4 - Résultat

- criticité calculée ;
- recommandation ;
- résumé ;
- bouton Enregistrer.

La recommandation doit pouvoir être recalculée lorsque la description change avant l'enregistrement.

### 11.7 Détail

Ordre recommandé :

1. référence et statut ;
2. criticité ;
3. site et équipement ;
4. description ;
5. recommandation ;
6. carte GPS ou coordonnées ;
7. galerie ;
8. timeline ;
9. actions autorisées.

### 11.8 Archives

- recherche ;
- filtres ;
- consultation en lecture seule ;
- date et auteur de l'archivage ;
- aucune modification métier.

### 11.9 Administration

- comptes pending ;
- validation ou refus ;
- changement de rôle ;
- désactivation ;
- promotion d'un successeur ;
- avertissement si l'action touche un administrateur.

---

## 12. Dashboard moderne

### 12.1 Objectif

Le dashboard doit aider à décider, pas seulement décorer l'accueil.

Il répond à quatre questions :

1. combien d'anomalies nécessitent une action ;
2. quelles anomalies sont critiques ;
3. quelles catégories reviennent le plus ;
4. quelle est l'activité récente.

### 12.2 Structure mobile

#### En-tête

- salutation et nom de l'utilisateur ;
- date locale ;
- avatar ou initiales ;
- bouton notifications locales facultatif.

#### Cartes KPI

Grille deux colonnes :

- actives ;
- nouvelles ;
- en cours ;
- critiques ouvertes ;
- résolues sur 7 jours ;
- archivées.

#### Graphiques

1. Donut par statut.
2. Barres horizontales des cinq catégories principales.
3. Courbe ou barres des créations sur les sept derniers jours.

#### Section opérationnelle

- anomalies critiques récentes ;
- dernières activités ;
- action `Créer une anomalie`.

### 12.3 Définitions exactes

```text
active =
  status IN (NEW, IN_PROGRESS, RESOLVED)

criticalOpen =
  criticality = CRITICAL
  AND status NOT IN (CLOSED, ARCHIVED)

resolvedLast7Days =
  resolvedAtUtc >= nowUtc - 7 days

archived =
  status = ARCHIVED
```

Ne pas calculer les KPI à partir de la liste déjà chargée dans l'interface. Le repository doit fournir des requêtes d'agrégation dédiées et réactives.

### 12.4 Bonnes pratiques graphiques

- maximum cinq catégories visibles ;
- regrouper les autres sous `Autres` ;
- afficher les valeurs en plus des couleurs ;
- afficher un état vide si aucune donnée ;
- éviter les effets 3D ;
- animations courtes ;
- légendes lisibles ;
- ne pas afficher un pourcentage sans valeur absolue.

### 12.5 Performance

- calculs SQLite ;
- un seul provider de snapshot du dashboard ;
- rafraîchissement après transaction ;
- aucun recalcul lourd dans `build()` ;
- test avec au moins 5 000 anomalies simulées.

---

## 13. GPS et photos

### 13.1 Permissions Android

Ajouter les permissions nécessaires :

- localisation précise ;
- localisation approximative ;
- caméra si capture directe.

Demander les permissions au moment de l'action, pas au premier démarrage.

### 13.2 GPS

Stocker :

- latitude ;
- longitude ;
- précision ;
- date de capture.

Si le GPS échoue :

- expliquer la raison ;
- proposer Réessayer ;
- permettre de continuer si la localisation n'est pas obligatoire.

### 13.3 Photos

- maximum quatre ;
- compression raisonnable ;
- limite de taille ;
- copie atomique vers le stockage privé ;
- miniature pour la liste ;
- suppression des fichiers orphelins ;
- nettoyage uniquement après transaction réussie.

---

## 14. Export ZIP

### 14.1 Format

Créer une archive Android standard contenant :

```text
smart-anomaly-AAAAMMJJ-HHMM.zip
|-- smart_anomaly_backup.json
|-- LISEZ-MOI.txt
`-- photos/
```

Le manifeste contient :

- version de l'application ;
- version du schéma ;
- version des règles ;
- date de sauvegarde ;
- nombre d'utilisateurs ;
- nombre d'anomalies ;
- nombre de photos ;
- sommes de contrôle.

### 14.2 Export

- réservé à l'administrateur ;
- produire un JSON versionné depuis les tables Drift ;
- partager le fichier via Android ;
- ne jamais exporter pendant une transaction.

### 14.3 Limite volontaire

Le ZIP est destiné à la consultation et au partage externe. Aucun import ou
remplacement de la base locale n'est proposé dans cette version.

---

## 15. Plan pas à pas

Chaque phase doit se terminer avec :

```text
flutter analyze
flutter test
```

Les deux commandes doivent réussir avant de continuer.

### Checklist directrice

- [ ] Phase 0 - Projet stable et compilable
- [ ] Phase 1 - Base Drift et fondations
- [ ] Phase 2 - Comptes et authentification locale
- [ ] Phase 3 - Référentiels et moteur de règles
- [ ] Phase 4 - Création, persistance, liste et détail
- [ ] Phase 5 - Formulaire professionnel complet
- [ ] Phase 6 - Recherche, filtres et tri
- [ ] Phase 7 - Workflow, permissions et historique
- [ ] Phase 8 - GPS et photos
- [ ] Phase 9 - Dashboard statistique
- [x] Phase 10 - Export ZIP Android
- [ ] Phase 11 - Finition et APK de soutenance

### Phase 0 - Stabiliser le projet

#### Travaux

- corriger les imports cassés ;
- renommer le fichier History ;
- faire pointer la route principale vers le Home Shell ;
- remplacer le test généré ;
- supprimer les imports inutilisés ;
- retirer les dossiers racine parasites ;
- confirmer Android comme seule plateforme produit ;
- mettre à jour le README.

#### Critère de sortie

- zéro erreur d'analyse ;
- l'application démarre ;
- la navigation principale fonctionne ;
- un test smoke vérifie l'écran de départ.

### Phase 1 - Installer les fondations

#### Travaux

- choisir les versions de packages ;
- remplacer Isar par Drift ;
- créer `AppDatabase` ;
- mettre en place les migrations ;
- créer les providers de dépendances ;
- créer un type `Result` ou des exceptions métier contrôlées ;
- configurer les logs sans secrets.

#### Critère de sortie

- ouverture et fermeture propres de la base ;
- migration testée ;
- repository testable en mémoire.

### Phase 2 - Authentification locale

#### Travaux

- tables utilisateurs et session ;
- hash et sel ;
- premier administrateur ;
- inscription pending ;
- approbation ;
- connexion et déconnexion ;
- code de récupération ;
- garde GoRouter ;
- écran de gestion des comptes.

#### Tests

- premier compte admin ;
- deuxième compte pending ;
- compte pending refusé à la connexion ;
- mot de passe incorrect ;
- récupération ;
- dernier admin protégé.

#### Critère de sortie

- aucun écran métier sans session active ;
- permissions testées hors interface.

### Phase 3 - Référentiels et règles

#### Travaux

- remplir sites et équipements ;
- convertir le document d'incidents ;
- créer le schéma JSON ;
- valider les fichiers au démarrage ;
- implémenter normalisation et scoring ;
- ajouter le fallback ;
- préparer les recommandations à valider.

#### Tests

- accents ;
- majuscules ;
- expression composée ;
- égalité de score ;
- mot exclu ;
- aucune correspondance ;
- JSON invalide.

#### Critère de sortie

- moteur pur, déterministe et couvert par tests.

### Phase 4 - Première fonctionnalité verticale

#### Travaux

- tables anomaly, photo et event ;
- entités immuables ;
- mapping data/domain ;
- repository complet ;
- création simple sans GPS ni photo ;
- liste réactive ;
- page de détail ;
- historique de création.

#### Critère de sortie

- créer une anomalie ;
- fermer l'application ;
- la rouvrir ;
- retrouver la donnée.

### Phase 5 - Formulaire professionnel

#### Travaux

- formulaire en étapes ;
- validation ;
- site Autre ;
- catégorie et type ;
- description ;
- preview recommandation ;
- confirmation ;
- gestion du double-clic ;
- restauration du brouillon facultative.

#### Critère de sortie

- aucune anomalie partielle après erreur ;
- messages de validation précis ;
- clavier et scroll corrects.

### Phase 6 - Liste et recherche

#### Travaux

- cartes ;
- recherche avec debounce ;
- filtres statut, criticité, catégorie et site ;
- tri ;
- état vide ;
- pagination ou chargement progressif si nécessaire.

#### Critère de sortie

- recherche fluide avec 5 000 enregistrements de test.

### Phase 7 - Workflow et historique

#### Travaux

- machine de transitions ;
- permissions ;
- modification ;
- clôture ;
- archivage admin ;
- timeline ;
- transactions atomiques.

#### Tests

- transitions valides ;
- transitions interdites ;
- verrouillage CLOSED ;
- archivage admin ;
- archivage refusé au technicien ;
- événements d'historique.

### Phase 8 - GPS et photos

#### Travaux

- permissions ;
- capture de position ;
- précision ;
- capture et sélection de photos ;
- copie vers stockage privé ;
- compression ;
- galerie ;
- nettoyage.

#### Critère de sortie

- aucune perte d'anomalie si une photo échoue ;
- maximum quatre photos appliqué dans le domaine ;
- comportement correct si permission refusée.

### Phase 9 - Dashboard

#### Travaux

- requêtes d'agrégation ;
- snapshot réactif ;
- KPI ;
- donut statut ;
- catégories principales ;
- tendance sept jours ;
- anomalies critiques récentes ;
- skeleton et états vides.

#### Critère de sortie

- tous les chiffres sont réconciliés avec des requêtes de contrôle ;
- aucune erreur avec base vide ;
- dashboard fluide avec 5 000 anomalies.

### Phase 10 - Export ZIP

#### Travaux

- export ;
- manifeste ;
- photos ;
- contrôle d'intégrité ;
- partage Android ;
- autorisation administrateur.

#### Critère de sortie

- sauvegarder ;
- ouvrir le ZIP sur Android ;
- vérifier le manifeste, les événements et les photos.

### Phase 11 - Finition

#### Travaux

- icône et splash ;
- nom Android ;
- applicationId définitif ;
- thème sombre seulement si le temps le permet ;
- accessibilité ;
- textes français cohérents ;
- gestion centralisée des erreurs ;
- README ;
- captures d'écran ;
- données de démonstration ;
- APK release signé.

---

## 16. Stratégie de tests

### Tests unitaires

- moteur de règles ;
- transitions de statut ;
- permissions ;
- génération de références ;
- hash et vérification ;
- agrégations du dashboard ;
- validation de formulaire.

### Tests repository

- CRUD ;
- transactions ;
- contraintes uniques ;
- relations ;
- migrations ;
- streams réactifs ;
- suppression de fichiers orphelins.

### Tests providers

- chargement ;
- erreur ;
- mutation ;
- invalidation ;
- session ;
- redirections.

### Tests widgets

- connexion ;
- formulaire ;
- liste vide ;
- filtres ;
- détail ;
- permissions administratives ;
- dashboard vide et rempli.

### Tests d'intégration

1. créer le premier admin ;
2. créer et approuver un technicien ;
3. se connecter ;
4. créer une anomalie avec recommandation ;
5. ajouter GPS et photos ;
6. changer les statuts ;
7. archiver ;
8. exporter et ouvrir le ZIP.

---

## 17. Définition de Done

Une fonctionnalité est terminée uniquement si :

- le besoin métier est satisfait ;
- les permissions sont vérifiées dans le domaine ;
- les erreurs ont une présentation utilisateur ;
- le chargement et l'état vide sont traités ;
- les données persistent après redémarrage ;
- les tests correspondants existent ;
- `flutter analyze` réussit ;
- `flutter test` réussit ;
- aucun secret n'apparaît dans les logs ;
- l'interface est testée sur un téléphone réel.

---

## 18. Risques principaux

| Risque | Réduction |
|---|---|
| Perte du téléphone | sauvegarde obligatoire |
| Mot de passe admin oublié | code de récupération |
| Aucun administrateur actif | protéger le dernier admin |
| Mauvaise règle appliquée | score, seuil et ruleId |
| Recommandation dangereuse | validation humaine |
| Horloge incorrecte | UTC et avertissement dans la documentation |
| Photos orphelines | transaction et nettoyage |
| Base incompatible après mise à jour | migrations testées |
| Dashboard incorrect | définitions de KPI et tests de réconciliation |
| Scope trop large | suivre les phases et le MVP |

---

## 19. MVP de soutenance

Le MVP est prêt pour une démonstration lorsque le scénario suivant fonctionne sans intervention technique :

1. installation de l'APK ;
2. création du premier administrateur ;
3. création et validation d'un technicien ;
4. connexion du technicien ;
5. création d'une anomalie avec GPS et photos ;
6. affichage de la recommandation ;
7. consultation par l'administrateur ;
8. passage à `IN_PROGRESS`, puis `RESOLVED`, puis `CLOSED` ;
9. archivage ;
10. mise à jour du dashboard ;
11. export et ouverture du ZIP ;
12. contrôle de la persistance du thème et de la langue.

---

## 20. Ordre de priorité

### Must have

- compilation propre ;
- base locale ;
- comptes ;
- création ;
- liste et détail ;
- règles ;
- workflow ;
- historique ;
- archivage ;
- sauvegarde.

### Should have

- GPS ;
- quatre photos ;
- dashboard complet ;
- recherche et filtres ;
- gestion des comptes.

### Could have

- thème sombre ;
- notifications locales ;
- export CSV/PDF ;
- brouillons ;
- carte géographique ;
- animations avancées.

### Hors périmètre

- backend ;
- web ;
- cloud ;
- synchronisation multi-appareils ;
- IA ;
- monitoring automatique ;
- chat ;
- notifications push.
