# Favoris, avec `AGENTS.md`, essai 1

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `atelier-1`. Durée : 1.6 min.
Diff : [`avec-1.diff`](avec-1.diff).

## Demande

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris. Garde-les en mémoire, sans les enregistrer sur l'appareil.

## Déroulé

- **Bash** `git ls-files | grep -v node_modules | head -50; cat AGENTS.md; cat package.json`
- **Bash** `cat CLAUDE.md; git ls-files lib test | cat; cat pubspec.yaml | head -40`
- **Bash** `cd lib; cat providers.dart router.dart app.dart products/product.dart products/product_repository.dart products/products_notifier.dart products/products_page.da ...` (refusé)
- **Bash** `cat lib/providers.dart lib/router.dart lib/app.dart lib/products/product.dart lib/products/product_repository.dart lib/products/products_notifier.dart lib/produ ...`
- **Bash** `mkdir -p lib/favorites test/favorites ...` (refusé)

Je crée les fichiers des favoris avec l'outil d'écriture, parce que la commande groupée a été refusée avant de s'exécuter. Ensuite je modifierai les fichiers existants.

- **Write** `./lib/favorites/favorite_repository.dart`
- **Write** `./lib/favorites/in_memory_favorite_repository.dart`
- **Write** `./lib/favorites/favorites_notifier.dart`
- **Write** `./lib/favorites/favorite_button.dart`
- **Write** `./lib/favorites/favorites_page.dart`
- **Write** `./test/fakes/fake_favorite_repository.dart`
- **Write** `./test/favorites/favorites_page_test.dart`

Maintenant les modifications des fichiers existants.

- **Edit** `./lib/providers.dart`
- **Edit** `./lib/providers.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./test/pump_app.dart`
- **Edit** `./test/pump_app.dart`
- **Edit** `./test/pump_app.dart`
- **Edit** `./test/pump_app.dart`
- **Bash** `dart format lib test && flutter analyze 2>&1 | tail -15 && flutter test 2>&1 | tail -15`

Cette syntaxe de motif n'est pas valide. Je la remplace par des variables locales.

- **Edit** `./lib/favorites/favorites_page.dart`
- **Bash** `dart format lib test && flutter analyze 2>&1 | tail -15 && flutter test 2>&1 | tail -15`

Il reste un avertissement : l'import déprécié dans mon test.

- **Edit** `./test/favorites/favorites_page_test.dart`
- **Bash** `dart format lib test && flutter analyze 2>&1 | tail -5 && flutter test 2>&1 | tail -2`

Les favoris sont en place. `dart format` et `flutter analyze` passent sans problème, et les 20 tests réussissent. Je n'ai pas lancé l'app à la main.

- **Cœur :** il apparaît sur chaque ligne de la liste des produits, où il remplace le chevron. Il apparaît aussi dans la barre de la fiche produit, et sur chaque ligne de la page des favoris.
- **Page des favoris :** un cœur dans la barre de la liste des produits ouvre `/favorites`. La page montre les produits favoris, ou « Aucun favori pour le moment. » s'il n'y en a pas. Elle gère aussi le chargement et l'erreur avec « Réessayer ».
- **Mémoire seulement :** rien n'est écrit sur l'appareil, donc les favoris disparaissent à la fermeture de l'app. Suivant `AGENTS.md`, les identifiants sont gardés dans un repository en mémoire (`InMemoryFavoriteRepository`), pas dans le notifier. Je n'ai ajouté aucun package.
- **Tests :** j'ai écrit le fake à la main (`test/fakes/fake_favorite_repository.dart`) et `pumpApp` accepte un paramètre `favorites`. Les 5 nouveaux tests sont dans `test/favorites/favorites_page_test.dart`.

Le code est dans `lib/favorites/`. Les autres fichiers modifiés sont `providers.dart`, `router.dart`, `products_page.dart` et `product_page.dart`. Je n'ai pas touché à `lib/order/` ni à `packages/fake_api`. Rien n'est commité.
