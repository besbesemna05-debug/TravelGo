# TravelGo

TravelGo est une application Flutter de découverte de destinations. Elle présente douze lieux internationaux et tunisiens dans un catalogue local, avec recherche, filtres, favoris, fiches détaillées, ouverture de Google Maps et partage. Elle ne réalise ni réservation ni paiement.

Les tarifs et les notes sont des exemples fictifs. Le profil est une donnée de démonstration et les favoris sont conservés en mémoire pendant la session. Les illustrations locales sont génériques ; les coordonnées sont à vérifier avant une utilisation réelle.

## Prérequis

- Flutter 3.50.2 ou une version ultérieure compatible avec le SDK Dart `>=3.8.0 <4.0.0`.
- Android Studio avec Android SDK et un émulateur, ou un appareil Android connecté.

Vérifier l’installation :

```powershell
flutter doctor -v
flutter doctor --android-licenses
```

## Installer et lancer

Depuis le dossier `TravelGo` :

```powershell
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run
```

Les actions Google Maps et le menu de partage doivent être vérifiés sur un appareil ou un émulateur Android.

## Structure

- `lib/data/` : profil et catalogue local.
- `lib/models/` : modèles des destinations et du profil.
- `lib/screens/` : accueil, exploration, favoris, profil, Tunisie et détails.
- `lib/widgets/` : carte réutilisable des destinations.
- `assets/images/` : illustrations locales utilisées par l’application.
- `test/` : tests de catalogue et de navigation.

## Corrections intégrées

- Les douze chemins d’images pointent maintenant vers les fichiers JPEG réellement livrés. L’image d’accueil utilise le même chemin corrigé.
- Les cartes et les fiches affichent le même indicatif monétaire en DT.
- Le thème, les cartes, les espacements, la navigation et les écrans vides ont été harmonisés autour de la palette bleu et turquoise du cahier des charges.
- La grille d’exploration, des favoris et de la Tunisie s’adapte à la largeur disponible ; les cartes limitent les débordements de texte.
- La recherche, les filtres cumulés, le tri et le compteur restent disponibles.
- L’ouverture Google Maps dispose d’une déclaration Android de visibilité pour les liens HTTPS.
- Les actions de favoris, l’aperçu par appui long, les retours visuels, le partage et la navigation existants sont conservés.

## Vérification

Les résultats des contrôles exécutés pour cette livraison et les limites de vérification sont consignés dans [RAPPORT_CORRECTIONS.md](RAPPORT_CORRECTIONS.md). Les rapports finaux sont disponibles dans `livrables/` : cahier des charges, présentation et rapport d’utilisation de l’IA. Le rapport de présentation précise les captures qui restent à effectuer sur un émulateur ou un appareil. Le lien GitHub reste à renseigner après publication réelle du dépôt.
