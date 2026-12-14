# Favoris, avec `AGENTS.md`, essai 3

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `atelier-1`. Durée : 1.6 min.
Diff : [`avec-3.diff`](avec-3.diff).

## Demande

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris. Garde-les en mémoire, sans les enregistrer sur l'appareil.

## Déroulé

- **Bash** `git ls-files | grep -v node_modules | head -50; cat AGENTS.md; cat package.json`
- **Bash** `cat CLAUDE.md; git ls-files lib test pubspec.yaml; cat pubspec.yaml | head -40`
- **Bash** `cd lib; cat providers.dart router.dart app.dart products/product.dart products/product_repository.dart products/products_notifier.dart products/products_page.da ...` (refusé)
- **Bash** `cd lib && cat providers.dart router.dart app.dart products/product.dart products/product_repository.dart products/products_notifier.dart products/products_page. ...`
- **Bash** `cat test/pump_app.dart test/fakes/fake_product_repository.dart test/products/products_page_test.dart test/products/product_page_test.dart`
- **Bash** `cd .. && cat test/pump_app.dart test/fakes/fake_product_repository.dart test/products/products_page_test.dart test/products/product_page_test.dart`

Je lis le code existant (repository, notifier, pages, tests) pour suivre le modèle de `lib/products/`. Je passe maintenant à l'écriture.

- **Bash** `mkdir -p lib/favorites test/favorites ...` (refusé)

Le shell a refusé la commande groupée. Je crée les fichiers un par un avec l'outil d'écriture.

- **Write** `./lib/favorites/favorites_repository.dart`
- **Write** `./lib/favorites/in_memory_favorites_repository.dart`
- **Write** `./lib/favorites/favorites_notifier.dart`
- **Write** `./lib/favorites/favorite_button.dart`
- **Write** `./lib/products/product_row.dart`
- **Write** `./lib/favorites/favorites_page.dart`
- **Write** `./test/fakes/fake_favorites_repository.dart`
- **Write** `./test/favorites/favorites_page_test.dart`

Maintenant, les modifications des fichiers existants.

- **Write** `./lib/products/products_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/providers.dart`
- **Bash** `cat >> lib/providers.dart <<'EOF' ...`
- **Edit** `./test/pump_app.dart`
- **Edit** `./test/pump_app.dart`
- **Edit** `./test/pump_app.dart`
- **Edit** `./test/pump_app.dart`
- **Bash** `dart format lib test | tail -3; flutter analyze 2>&1 | tail -15; flutter test 2>&1 | tail -15`
- **Bash** `sed -i "s#package:flutter/material.dart#package:material_ui/material_ui.dart#" test/favorites/favorites_page_test.dart && dart format lib test | tail -1; flutte ...` (refusé)
- **Edit** `./test/favorites/favorites_page_test.dart`
- **Bash** `flutter analyze 2>&1 | tail -3`

Les favoris sont en place : un cœur sur chaque produit et une page qui les liste. `dart format` et `flutter analyze` passent. Les 19 tests ont passé au dernier `flutter test`. Depuis, je n'ai changé qu'un import dans le test des favoris, puis relancé `flutter analyze`, sans relancer `flutter test`. Je n'ai pas lancé l'app, donc l'affichage reste à vérifier à l'œil.

- **Cœur** : il apparaît à droite de chaque ligne de la liste, à la place de la flèche. Il apparaît aussi dans la barre de la fiche produit. Il est plein et rouge quand le produit est en favori.
- **Page Favoris** : elle est à `/favorites`, ouverte par un cœur dans la barre de la page Produits. Elle réutilise les mêmes lignes que la liste, donc on peut retirer un favori depuis la page. Sans favori, elle affiche « Aucun favori pour le moment. ».
- **Mémoire seulement** : un `InMemoryFavoritesRepository` garde les identifiants, et rien n'est écrit sur l'appareil. Les favoris sont perdus à la fermeture de l'app. Le notifier passe par ce repository, comme demandé dans `AGENTS.md`.
- **Code ajouté** : `lib/favorites/` contient le repository, son implémentation en mémoire, le notifier, le bouton cœur et la page. J'ai déplacé la ligne de produit dans `lib/products/product_row.dart`, pour que la liste et les favoris la partagent.
- **Tests** : `test/favorites/favorites_page_test.dart` couvre les cas suivants.
  - **Page vide** : le message s'affiche sans favori.
  - **Ajout** : on met un produit en favori depuis la liste, puis on le retrouve sur la page.
  - **Retrait** : on retire un favori depuis la page.
  - **Fiche produit** : on met un produit en favori depuis sa fiche.
  
  J'ai aussi ajouté le fake `FakeFavoritesRepository`, et `pumpApp` accepte maintenant un paramètre `favorites`.

Je n'ai pas touché à `lib/order/`, ni à `packages/fake_api`, et je n'ai ajouté aucun package.
