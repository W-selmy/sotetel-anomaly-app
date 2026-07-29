# Smart Anomaly Manager

Application Flutter Android de ticketage d’anomalies terrain, entièrement
locale et utilisable hors ligne.

## Fonctionnalités

- premier compte administrateur, comptes suivants soumis à approbation ;
- rôles administrateur, approbateur et technicien ;
- promotion d’un successeur administrateur confirmée en deux étapes ;
- mots de passe et codes de récupération hachés avec Argon2id ;
- création guidée d’une anomalie avec date/heure automatique ;
- nom et identifiant du compte créateur visibles sur chaque anomalie ;
- géolocalisation et jusqu’à quatre photos ;
- recommandation et criticité déterministes depuis les fichiers JSON locaux ;
- cycle `Nouvelle → En cours → Résolue → Clôturée → Archivée` ;
- historique auditable de chaque changement ;
- dashboard local avec KPI, statuts, catégories et activité récente ;
- export ZIP lisible et partageable sur Android des comptes, anomalies et
  photos ;
- thème clair/sombre, langues française, anglaise et arabe ;
- écran À propos avec les informations techniques du projet.

Les données d’une installation ne sont pas synchronisées avec un autre
appareil. Il n’existe ni serveur ni compte cloud.

## Lancer le projet

Prérequis : Flutter compatible avec Dart 3.12 et un SDK Android configuré.

```powershell
flutter pub get
flutter test
flutter run
```

Construire un APK de démonstration :

```powershell
flutter build apk --debug
```

L’APK est généré dans `build/app/outputs/flutter-apk/app-debug.apk`.

## Configuration métier

Les listes et règles locales sont dans `assets/config/` :

- `categories.json`
- `sites.json`
- `equipment_types.json`
- `rules.json`
- `recommendations.json`

Le schéma et les décisions d’architecture sont détaillés dans
[`docs/PROJECT_COMPLETION_GUIDE.md`](docs/PROJECT_COMPLETION_GUIDE.md).

## Tests

La suite couvre la base Drift, l’authentification, l’approbation, la
récupération de mot de passe, le moteur de règles et le workflow des anomalies.

```powershell
flutter analyze
flutter test
```
