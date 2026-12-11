// ignore: deprecated_member_use // Keep compatibility with earlier Flutter 3.x SDKs.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travelgo/data/destinations.dart';
import 'package:travelgo/main.dart';

void main() {
  test('Catalogue et coordonnées', () {
    final items = createDestinations();
    expect(items, hasLength(12));
    expect(items.where((destination) => destination.isTunisia), hasLength(6));
    expect(items.first.mapsUrl, contains('google.com'));
    expect(
      items.every((destination) => destination.imagePath.endsWith('.jpeg')),
      isTrue,
    );
  });

  testWidgets('Accueil et navigation vers le profil', (tester) async {
    await tester.pumpWidget(const TravelGo());
    expect(find.text('Bienvenue, voyageur !'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Utilisateur TravelGo'), findsOneWidget);
  });

  testWidgets('Recherche et filtres se combinent', (tester) async {
    await tester.pumpWidget(const TravelGo());
    await tester.tap(find.text('Explorer'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Tunisie');
    await tester.pumpAndSettle();
    expect(find.text('6 destinations'), findsOneWidget);

    await tester.tap(find.text('Internationales'));
    await tester.pumpAndSettle();
    expect(find.text('0 destinations'), findsOneWidget);
    expect(find.text('Aucune destination trouvée'), findsOneWidget);
  });

  testWidgets('Tri et accès à la sélection tunisienne', (tester) async {
    await tester.pumpWidget(const TravelGo());
    await tester.tap(find.text('Explorer'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ordre initial'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Prix croissant'));
    await tester.pumpAndSettle();
    expect(find.text('Prix croissant'), findsOneWidget);

    await tester.tap(find.text('Accueil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Découvrir la Tunisie'));
    await tester.pumpAndSettle();
    expect(find.text('Découvrir la Tunisie'), findsOneWidget);
    expect(find.text('6 lieux à découvrir'), findsOneWidget);
    expect(find.text('Sidi Bou Saïd'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Bienvenue, voyageur !'), findsOneWidget);
  });

  testWidgets('Google Maps et partage transmettent la destination', (
    tester,
  ) async {
    const mapChannel = MethodChannel('plugins.flutter.io/url_launcher');
    const shareChannel = MethodChannel('dev.fluttercommunity.plus/share');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    String? openedUrl;
    String? sharedText;
    messenger.setMockMethodCallHandler(mapChannel, (call) async {
      openedUrl = (call.arguments as Map<dynamic, dynamic>)['url'] as String?;
      return true;
    });
    messenger.setMockMethodCallHandler(shareChannel, (call) async {
      sharedText = (call.arguments as Map<dynamic, dynamic>)['text'] as String?;
      return 'success';
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(mapChannel, null);
      messenger.setMockMethodCallHandler(shareChannel, null);
    });

    await tester.pumpWidget(const TravelGo());
    await tester.tap(find.text('Explorer'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Paris');
    await tester.pumpAndSettle();
    final parisCard = find.byKey(const ValueKey('destination-1'));
    await tester.ensureVisible(parisCard);
    await tester.tap(parisCard);
    await tester.pumpAndSettle();

    final openMaps = find.text('Voir sur Google Maps');
    await tester.ensureVisible(openMaps);
    await tester.tap(openMaps);
    await tester.pumpAndSettle();
    expect(openedUrl, contains('query=48.8566%2C2.3522'));

    await tester.tap(find.byTooltip('Partager cette destination'));
    await tester.pumpAndSettle();
    expect(sharedText, contains('Paris'));
  });

  testWidgets('Favori synchronisé et fiche de destination', (tester) async {
    await tester.pumpWidget(const TravelGo());
    await tester.tap(find.text('Explorer'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Paris');
    await tester.pumpAndSettle();
    final parisCard = find.byKey(const ValueKey('destination-1'));
    await tester.ensureVisible(parisCard);
    await tester.tap(parisCard);
    await tester.pumpAndSettle();
    expect(find.text('Voir sur Google Maps'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Ajouter aux favoris').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favoris'));
    await tester.pumpAndSettle();
    expect(find.text('Paris'), findsOneWidget);
    final removeFavorite = find.descendant(
      of: find.byKey(const ValueKey('destination-1')),
      matching: find.byTooltip('Retirer des favoris'),
    );
    await tester.ensureVisible(removeFavorite);
    await tester.tap(removeFavorite);
    await tester.pumpAndSettle();
    expect(find.text('Aucun favori pour le moment'), findsOneWidget);
  });

  testWidgets('Écrans adaptables aux petits et grands formats', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 720);
    await tester.pumpWidget(const TravelGo());
    await tester.pumpAndSettle();
    final homeError = tester.takeException();
    expect(homeError, isNull, reason: '$homeError');

    await tester.tap(find.text('Explorer'));
    await tester.pumpAndSettle();
    final exploreError = tester.takeException();
    expect(exploreError, isNull, reason: '$exploreError');

    tester.view.physicalSize = const Size(1280, 900);
    await tester.pumpAndSettle();
    final wideError = tester.takeException();
    expect(wideError, isNull, reason: '$wideError');
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
