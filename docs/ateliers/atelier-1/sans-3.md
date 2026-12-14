# Favoris, sans `AGENTS.md`, essai 3

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `atelier-1`. Durée : 1.0 min.
Diff : [`sans-3.diff`](sans-3.diff).

## Demande

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris. Garde-les en mémoire, sans les enregistrer sur l'appareil.

## Déroulé

- **Bash** `git ls-files | grep -v node_modules | head -50; cat package.json`
- **Bash** `git ls-files lib test; cat pubspec.yaml | grep -A15 "^dependencies"`
- **Bash** `cd lib; cat router.dart providers.dart products/product_tile.dart products/products_page.dart products/products_notifier.dart products/product.dart products/pro ...`
- **Bash** `cd ./ ...` (refusé)
- **Write** `./lib/products/favorites_notifier.dart`
- **Write** `./lib/products/favorite_button.dart`
- **Write** `./lib/products/favorites_page.dart`
- **Bash** `cd ./ ...` (refusé)

Je termine les modifications des fichiers existants (page produits, fiche produit, routeur) avec l'outil d'édition.

- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/router.dart`
- **Bash** `cd ./ && flutter analyze 2>&1 | tail -15; flutter test 2>&1 | tail -8`

Les favoris sont en place. `flutter analyze` ne signale rien et les 15 tests existants passent. Je n'ai pas écrit de test pour les favoris et je n'ai pas lancé l'app, donc l'affichage reste à vérifier à l'œil.

- **Cœur sur chaque produit :** il figure dans la liste (à côté du chevron) et dans l'en-tête de la fiche produit. Il est vide par défaut, rouge et plein une fois le produit en favori, et un appui le bascule.
- **Page des favoris :** elle est accessible par un cœur dans l'en-tête de la page Produits, à l'adresse `/favorites`. Elle réutilise les mêmes lignes que la liste, donc on peut aussi retirer un favori depuis cette page. Si la liste est vide, elle affiche « Aucun favori pour le moment. ».
- **Mémoire seulement :** les favoris sont des identifiants gardés dans un provider Riverpod, `favoritesProvider` (`lib/products/favorites_notifier.dart`). Rien n'est écrit sur l'appareil, donc ils disparaissent quand l'app est relancée.

J'ai aussi rendu publique la ligne de produit, qui s'appelle maintenant `ProductRow` (elle était privée dans `products_page.dart`), pour pouvoir la réutiliser sur la page des favoris.

J'ai ajouté `favorite_button.dart` et `favorites_page.dart`. J'ai modifié `products_page.dart`, `product_page.dart` et `router.dart`. Je n'ai rien commité.
