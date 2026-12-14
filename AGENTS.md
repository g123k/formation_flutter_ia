# Formation Flutter IA

Une petite boutique, qui marche hors ligne : des produits, une fiche, une commande.

## Commandes
- Lancer : `flutter run -d <appareil> --vmservice-out-file=.dart_tool/vmservice.txt`.
  Ce fichier donne l'adresse du VM Service. S'il existe déjà, essayer de s'y connecter avant de relancer.
- Dans Chrome, ajouter `--no-web-resources-cdn`.
- Avant de terminer : `dart format lib test`, `flutter analyze`, `flutter test`.

## Code
- `lib/products/` est le modèle à suivre : un repository, un notifier Riverpod, une page.
- Toute donnée passe par un repository, même gardée en mémoire : le notifier ne la détient pas.
- `lib/order/` est de l'ancien code : ne pas le copier, ni le réécrire sans demande.
- Le code est en anglais, les textes affichés sont en français.

## Tests
- Chaque repository a son fake, écrit à la main : `test/fakes/fake_product_repository.dart`.
  Aucun package de mocks.
- Chaque nouvelle page a un test de widget, qui démarre l'app avec `pumpApp`.

## Limites
- Demander avant d'ajouter un package.
- `packages/fake_api` est le serveur d'une autre équipe : ne jamais le modifier.
