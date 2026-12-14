# Favoris, sans `AGENTS.md`, essai 2

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `atelier-1`. Durée : 1.5 min.
Diff : [`sans-2.diff`](sans-2.diff).

## Demande

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris. Garde-les en mémoire, sans les enregistrer sur l'appareil.

## Déroulé

- **Bash** `git ls-files | grep -v node_modules | head -50 && cat package.json`

Projet Flutter.

- **Bash** `git ls-files lib test pubspec.yaml && cat pubspec.yaml | grep -v '^\s*#' && wc -l $(git ls-files lib)` (refusé)
- **Bash** `git ls-files lib test pubspec.yaml`
- **Read** `./pubspec.yaml`
- **Bash** `cd ./lib && cat router.dart providers.dart products/product_tile.dart products/products_page.dart products/products_notifier.dart products/product_page.dart pro ...`
- **Bash** `cd ./lib/products && cat > favorites_notifier.dart <<'EOF' ...` (refusé)
- **Write** `./lib/products/favorites_notifier.dart`
- **Write** `./lib/products/favorite_button.dart`
- **Write** `./lib/products/favorites_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/router.dart`
- **Bash** `cd ./ && dart format lib && flutter analyze 2>&1 | tail -15 && flutter test 2>&1 | tail -8`

Les favoris sont en place et les tests existants passent. J'ajoute maintenant un test pour la nouvelle fonctionnalité.

- **Bash** `cd ./test && cat pump_app.dart products/products_page_test.dart && head -30 fakes/fake_product_repository.dart`
- **Bash** `cd ./ && grep -n "id:" test/fakes/fake_product_repository.dart`
- **Write** `./test/products/favorites_page_test.dart`
- **Bash** `python3 - <<'EOF' ...` (refusé)
- **Edit** `./test/products/favorites_page_test.dart`
- **Edit** `./test/products/favorites_page_test.dart`
- **Bash** `dart format test && flutter analyze 2>&1 | tail -8 && flutter test 2>&1 | tail -5`

Je retire un import inutile signalé par l'analyse, puis je relance la vérification.

- **Edit** `./test/products/favorites_page_test.dart`
- **Bash** `flutter analyze 2>&1 | tail -4 && flutter test 2>&1 | tail -2`

Les favoris sont en place. L'analyse ne signale aucun problème et les 18 tests passent, dont 3 nouveaux. Je n'ai pas lancé l'app à la main.

- **Mémoire seulement** : les favoris sont un ensemble d'identifiants dans un provider Riverpod (`lib/products/favorites_notifier.dart`). Rien n'est écrit sur l'appareil, donc ils sont perdus au redémarrage de l'app.
- **Cœur sur chaque produit** : le même bouton (`lib/products/favorite_button.dart`) apparaît dans chaque ligne de la liste et dans la barre de la fiche produit. Il est vide, puis plein et rouge une fois le produit en favori.
- **Page des favoris** : la route `/favorites` (`lib/products/favorites_page.dart`) liste les produits favoris. Taper une ligne ouvre la fiche, et le cœur permet de retirer le produit. Quand il n'y a aucun favori, elle affiche « Aucun favori pour l'instant. ». On y accède par un cœur dans la barre de la page Produits.

Les trois tests (`test/products/favorites_page_test.dart`) vérifient l'état vide, l'ajout puis le retrait d'un produit, et le cœur sur la fiche produit.

Je n'ai rien committé.
