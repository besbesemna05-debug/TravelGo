# Rapport de correction TravelGo

## Projet examiné

L’application principale est un projet Flutter/Dart dans `TravelGo/`. L’archive contenait aussi un fichier Dart vide à la racine, hors de cette application ; il n’a pas été mélangé aux sources actives. Les dossiers de compilation et caches présents dans l’archive ont été exclus du projet livré, car Flutter et Gradle les régénèrent.

Le cahier des charges décrit un catalogue local, sans réservation ni paiement, avec quatre onglets, une sélection tunisienne, les favoris de session, Google Maps et le partage. Les prix, notes et le profil sont signalés comme fictifs. Les rapports académiques marqués « à compléter » ont été conservés sans ajout de résultats ou de captures non vérifiés.

## Défauts corrigés

- **Images absentes à l’exécution :** les douze entrées de données pointaient vers `1.png` à `12.png`, alors que les fichiers livrés sont `1.png.jpeg` à `12.png.jpeg`. Tous les chemins utilisés par les fiches et l’accueil correspondent maintenant aux fichiers présents. Les douze images ont été vérifiées comme JPEG panoramiques lisibles.
- **Prix contradictoires :** les cartes affichaient des euros et les fiches des dinars tunisiens. L’unité affichée est harmonisée en DT sur toutes les cartes et fiches.
- **Interface incohérente :** les pages avaient des espacements, styles de carte et hiérarchies différents. Le thème bleu/turquoise, les cartes, les titres, les formulaires, la navigation et les états vides sont maintenant cohérents.
- **Débordement sur écran étroit :** le texte d’action de la bannière d’accueil pouvait dépasser à 320 px. Il est désormais limité sur une ligne avec troncature contrôlée.
- **Cœur difficile à toucher :** les contrôles favoris étaient imbriqués dans la zone tactile qui ouvrait la fiche. Les zones de l’image, du contenu et du cœur sont séparées. L’ajout et le retrait depuis les listes restent synchronisés.
- **Ouverture de Maps sur Android :** le manifeste déclare la visibilité des intentions HTTPS nécessaires à l’ouverture du lien externe.
- **Configuration et documentation :** la contrainte Dart du projet est alignée sur `flutter_lints 6` (Dart 3.8 minimum). Le README indique les commandes réellement adaptées au projet Android et n’annonce pas une cible Web absente.

Les fonctions de recherche, filtres cumulés, tri, navigation, gestes par double/appui long, favoris, profil, partage et ouverture de la carte ont été conservées.

## Contrôles exécutés

- `flutter pub get --offline` : dépendances résolues depuis le cache disponible.
- `dart format lib test` : sources formatées.
- `flutter analyze --no-pub` : aucune anomalie signalée.
- `flutter test --no-pub` : **7 tests réussis**, couvrant le catalogue, la navigation, la recherche, les filtres, le tri, l’écran Tunisie, les favoris, les fiches, les appels Maps/partage et les formats 320 × 720 et 1 280 × 900.
- `flutter build apk --no-pub` : **APK Android compilé** (`app-release.apk`, 57,1 Mo).
- Les XML du manifeste Android sont valides et les chemins des images du catalogue existent.

## Limites restantes

Aucun émulateur ni appareil Android n’était connecté. L’APK a été compilé, mais son installation et l’ouverture des applications natives Maps/partage n’ont pas été vérifiées sur un appareil. Les tests widget interceptent ces deux appels au niveau des canaux Flutter. Le build signale également que la version verrouillée de `share_plus` applique encore le Kotlin Gradle Plugin ; le build actuel réussit, mais une future version Flutter pourra exiger la migration du plugin.

## Lancement

Depuis le dossier `TravelGo`, avec Flutter et le SDK Android configurés :

```powershell
flutter pub get
flutter run
```

Pour contrôler le code et les tests :

```powershell
flutter analyze
flutter test
```
