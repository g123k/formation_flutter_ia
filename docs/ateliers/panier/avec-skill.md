# Panier, avec le skill

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `main`. Durée : 0.9 min.
Diff : [`avec-skill.diff`](avec-skill.diff).

## Demande

> /add-screen panier

## Déroulé

Je commence par explorer le projet.

- **Bash** `git ls-files | head -50 && cat router.dart lib/router.dart 2>/dev/null`
- **Bash** `git ls-files | grep -v -E '^(android|ios|macos|web|linux|windows|assets)/' ; cat CLAUDE.md AGENTS.md; cat order/order_page.dart; ls; ls test 2>/dev/null`
- **Bash** `cd ./lib && cat products/products_page.dart products/products_notifier.dart products/product_provider.dart providers.dart products/product.dart products/price_f ...` (refusé)
- **Read** `./lib/products/products_page.dart`
- **Read** `./lib/products/products_notifier.dart`
- **Read** `./lib/providers.dart`
- **Read** `./test/pump_app.dart`
- **Read** `./test/products/products_page_test.dart`
- **Read** `./lib/products/product.dart`
- **Read** `./lib/products/price_format.dart`
- **Bash** `mkdir lib/panier test/panier && cat > lib/panier/cart_notifier.dart <<'EOF' ...` (refusé)
- **Write** `./lib/panier/cart_notifier.dart`
- **Write** `./lib/panier/panier_page.dart`
- **Write** `./test/panier/panier_page_test.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/router.dart`

Je crée la page panier et sa route. Je lance maintenant le format, l'analyse et les tests.

- **Bash** `dart format lib test && flutter analyze && flutter test 2>&1 | tail -15`

L'écran panier est en place à la route `/panier`. `dart format`, `flutter analyze` (aucun problème) et `flutter test` (17 tests) passent.

- **Page :** `lib/panier/panier_page.dart` lit les produits et le panier avec Riverpod. Elle affiche chaque ligne (quantité × prix) avec un bouton « Retirer », puis le total. Elle gère l'état vide, le chargement et l'erreur avec réessai.
- **État :** `lib/panier/cart_notifier.dart` est un notifier Riverpod (`cartProvider`) qui garde la quantité par id de produit, avec `add` et `remove`.
- **Route :** `/panier` est ajoutée dans `lib/router.dart`.
- **Tests :** `test/panier/panier_page_test.dart` couvre le panier vide, puis l'affichage des lignes avec le retrait d'une ligne. Les deux tests démarrent l'app avec `pumpApp`.

Deux choses manquent encore :
- Aucun écran n'ajoute de produit au panier, donc la page reste vide dans l'app. Le test remplit le panier directement via le notifier.
- Aucun lien ne mène à `/panier`, ni depuis la liste des produits ni depuis la fiche produit.

Je peux ajouter un bouton « Ajouter au panier » sur la fiche produit et une icône panier dans la barre de la liste. Ça modifie `lib/products/`, donc je préfère votre accord avant.
