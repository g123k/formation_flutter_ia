# Favoris, avec la première version de `AGENTS.md`

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `atelier-1`. Durée : 1.0 min.
Diff : [`avec-0-regle-implicite.diff`](avec-0-regle-implicite.diff).

## Demande

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris. Garde-les en mémoire, sans les enregistrer sur l'appareil.

## Déroulé

- **Bash** `git ls-files | grep -v node_modules | head -50; cat AGENTS.md; cat package.json`
- **Bash** `cat CLAUDE.md; git ls-files lib test; cat pubspec.yaml | sed -n 1,40p; cat lib/products/*.dart lib/main.dart lib/app.dart 2>/dev/null; cat test/fakes/*.dart; ls ...`
- **Bash** `cat lib/router.dart lib/providers.dart test/pump_app.dart test/products/products_page_test.dart test/products/products_notifier_test.dart`
- **Bash** `cat > lib/products/favorites_notifier.dart <<'EOF' ...` (refusé)
- **Write** `./lib/products/favorites_notifier.dart`
- **Write** `./lib/products/favorite_button.dart`
- **Write** `./lib/products/favorites_page.dart`
- **Write** `./test/products/favorites_page_test.dart`
- **Bash** `cd lib && sed -i 's/_ProductRow/ProductRow/g; s#^import .price_format.dart.;#import '"'"'favorite_button.dart'"'"';\n&#' products/products_page.dart products/pr ...` (refusé)

Je continue : les nouveaux fichiers sont écrits, il me reste à brancher le cœur dans les pages existantes et la route `/favorites`.

- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/router.dart`
- **Bash** `dart format lib test && flutter analyze && flutter test 2>&1 | tail -15`

Les favoris sont en place. `dart format`, `flutter analyze` et `flutter test` passent : 18 tests, dont 3 nouveaux. Je n'ai pas lancé l'app pour la voir tourner.

- **Cœur :** il y en a un sur chaque ligne de la liste et un dans la barre de la fiche produit. Un cœur plein et rouge veut dire que le produit est en favori. Un second appui le retire.
- **Page des favoris :** elle est sur la route `/favorites`. On y accède par le cœur dans la barre de la page Produits. Elle liste les produits favoris, ou affiche « Pas encore de favoris. » s'il n'y en a aucun.
- **Mémoire seulement :** les favoris sont des identifiants gardés dans un notifier Riverpod, `lib/products/favorites_notifier.dart`. Rien n'est écrit sur l'appareil, donc ils sont perdus à chaque redémarrage de l'app. Je n'ai ajouté aucun package.
- **Autres fichiers :** j'ai ajouté `favorite_button.dart` et `favorites_page.dart` dans `lib/products/`, et la route dans `lib/router.dart`.
- **Liste partagée :** j'ai rendu `ProductRow` public pour que la page des favoris réutilise la même ligne que la liste. J'ai aussi relié les cœurs dans `products_page.dart` et `product_page.dart`.
- **Tests :** `test/products/favorites_page_test.dart` couvre la page vide, l'ajout depuis la liste, puis l'ajout et le retrait depuis la fiche.
