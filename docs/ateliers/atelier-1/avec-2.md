# Favoris, avec `AGENTS.md`, essai 2

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `atelier-1`. Durée : 1.6 min.
Diff : [`avec-2.diff`](avec-2.diff).

## Demande

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris. Garde-les en mémoire, sans les enregistrer sur l'appareil.

## Déroulé

- **Bash** `git ls-files | grep -v node_modules | head -50; cat AGENTS.md; cat package.json`
- **Bash** `cat CLAUDE.md; git ls-files lib test pubspec.yaml; cat pubspec.yaml | sed -n 1,40p; for f in $(git ls-files lib/products lib/main.dart lib/app.dart test | head  ...` (refusé)
- **Bash** `cat CLAUDE.md; git ls-files lib test pubspec.yaml`
- **Bash** `cd lib; cat app.dart router.dart providers.dart products/product.dart products/product_repository.dart products/products_notifier.dart products/products_page.da ...` (refusé)
- **Bash** `cat lib/app.dart lib/router.dart lib/providers.dart lib/products/product.dart lib/products/product_repository.dart lib/products/products_notifier.dart lib/produ ...`

Je lis le code existant (le modèle `lib/products/`). Je vais maintenant écrire un repository de favoris en mémoire, un notifier, la page, le cœur et la route.

- **Bash** `mkdir -p lib/favorites ...` (refusé)

La commande groupée a été refusée. Je crée les fichiers un par un avec l'outil d'écriture.

- **Write** `./lib/favorites/favorites_repository.dart`
- **Write** `./lib/favorites/in_memory_favorites_repository.dart`
- **Write** `./lib/favorites/favorites_notifier.dart`
- **Write** `./lib/favorites/favorite_button.dart`
- **Write** `./lib/favorites/favorites_page.dart`
- **Write** `./test/fakes/fake_favorites_repository.dart`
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

Un avertissement : j'ai importé `flutter/material.dart`, qui est déprécié. Je le remplace par `material_ui`.

- **Edit** `./test/favorites/favorites_page_test.dart`
- **Bash** `dart format lib test && flutter analyze 2>&1 | tail -5 && flutter test 2>&1 | tail -2`

Les favoris sont en place : chaque produit a un cœur, et une page « Favoris » liste ceux que vous avez cochés. `dart format`, `flutter analyze` et `flutter test` passent (19 tests). Je n'ai pas lancé l'app dans un navigateur ou sur un appareil.

- **Où sont les cœurs :** dans la liste des produits (à la place du chevron) et dans la barre de la fiche produit. Un tap ajoute ou retire le favori.
- **La page :** elle s'ouvre par le cœur dans la barre de « Produits », à l'adresse `/favorites`. Elle affiche « Aucun favori pour le moment. » quand il n'y en a pas, et chaque ligne a son cœur pour retirer le favori.
- **Mémoire seulement :** les favoris sont des identifiants gardés en mémoire (`InMemoryFavoritesRepository`). Ils disparaissent à la fermeture de l'app. Ils sont aussi perdus si l'app recrée son conteneur de providers.
- **Organisation :** le code est dans `lib/favorites/`, sur le modèle de `lib/products/` : un repository, un notifier Riverpod, une page. J'ai ajouté `favoritesRepositoryProvider` dans `lib/providers.dart`, et le notifier ne détient pas la donnée.
- **Tests :** j'ai écrit un fake à la main (`test/fakes/fake_favorites_repository.dart`) et quatre tests de widget dans `test/favorites/`. `pumpApp` accepte maintenant un paramètre `favorites`.

Je n'ai pas touché à `lib/order/`, à `packages/fake_api` ni aux packages.
