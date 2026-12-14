# Favoris, sans `AGENTS.md`, essai 1

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `atelier-1`. Durée : 0.8 min.
Diff : [`sans-1.diff`](sans-1.diff).

## Demande

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris. Garde-les en mémoire, sans les enregistrer sur l'appareil.

## Déroulé

- **Bash** `git ls-files | head -50 && cat package.json 2>/dev/null`
- **Bash** `git ls-files lib test; cat pubspec.yaml | sed -n 1,40p`
- **Bash** `cd ./lib && cat router.dart providers.dart products/product_tile.dart products/products_page.dart products/products_notifier.dart products/product.dart products ...`
- **Bash** `cd ./ && cat > lib/products/favorites_notifier.dart <<'EOF' ...` (refusé)
- **Write** `./lib/products/favorites_notifier.dart`
- **Write** `./lib/products/favorite_button.dart`
- **Write** `./lib/products/favorites_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/router.dart`

Je vérifie maintenant que le code compile et que les tests existants passent.

- **Bash** `cd ./ && flutter analyze 2>&1 | tail -15 && flutter test 2>&1 | tail -8`

Les favoris sont en place. `flutter analyze` ne signale rien et les 15 tests existants passent. Je n'ai écrit aucun test pour les favoris et je n'ai pas lancé l'app, donc le cœur et la page ne sont pas vérifiés à l'écran.

- **Mémoire seulement :** `lib/products/favorites_notifier.dart` garde les identifiants favoris dans un `Set` Riverpod. Rien n'est écrit sur l'appareil, donc les favoris disparaissent quand l'app redémarre.
- **Cœur sur chaque produit :** `lib/products/favorite_button.dart` est un cœur vide ou rouge plein selon l'état. Il apparaît sur chaque ligne de la liste, à côté du chevron.
- **Page des favoris :** `lib/products/favorites_page.dart` liste les produits favoris. Elle affiche « Aucun favori pour le moment. » quand il n'y en a pas. Chaque ligne a aussi un cœur pour retirer le favori, et un appui ouvre la fiche produit.
- **Accès :** j'ai ajouté une icône cœur dans la barre de la page Produits, qui mène à la route `/favorites` (`lib/router.dart`).

Je n'ai pas mis de cœur sur la fiche produit, car vous parliez de « chaque produit » dans la liste. Il suffit d'y ajouter `FavoriteButton`. Voulez-vous que je le fasse, et que j'écrive des tests pour les favoris ?
