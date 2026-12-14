# Panier, sans le skill

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `main`. Durée : 1.2 min.
Diff : [`sans-skill.diff`](sans-skill.diff).

## Demande

> Ajoute un écran panier.

## Déroulé

Je commence par explorer le projet pour comprendre sa stack.

- **Bash** `git ls-files | head -50 && cat package.json 2>/dev/null`
- **Bash** `cat CLAUDE.md AGENTS.md && git ls-files lib test && cat pubspec.yaml`
- **Bash** `cd ./lib && cat router.dart providers.dart products/product.dart products/product_page.dart products/products_notifier.dart products/products_page.dart products ...`
- **Bash** `cd ./ && mkdir -p lib/cart test/cart && cat > lib/cart/cart_notifier.dart <<'EOF' ...` (refusé)
- **Bash** `cd ./ && git status --short` (refusé)
- **Bash** `git status --short; ls cart ../test/cart 2>&1 | head`

Rien n'a été écrit : la commande groupée a été rejetée à cause d'un espace Unicode. Je recrée les fichiers un par un avec l'outil d'écriture.

- **Write** `./lib/cart/cart_notifier.dart`
- **Write** `./lib/cart/cart_page.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/router.dart`
- **Edit** `./lib/products/products_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Edit** `./lib/products/product_page.dart`
- **Write** `./test/cart/cart_page_test.dart`
- **Bash** `cd ./; dart format lib test; flutter analyze 2>&1 | tail -15; flutter test 2>&1 | tail -15`

L'écran panier est ajouté. `flutter analyze` ne signale rien et les 17 tests passent, dont 2 nouveaux. Je n'ai pas lancé l'app sur un appareil.

- **Écran** : `lib/cart/cart_page.dart`, accessible sur la route `/cart`. Chaque ligne affiche le produit, son sous-total et des boutons -, + et supprimer. Le total est en bas de l'écran, et un message s'affiche quand le panier est vide.
- **État** : `lib/cart/cart_notifier.dart`, un notifier Riverpod. La quantité reste comprise entre 1 et le stock du produit.
- **Accès** : une icône panier dans la barre de la liste des produits, et un bouton « Ajouter au panier » sur la fiche produit. Un tap sur une ligne du panier ouvre la fiche du produit.
- **Tests** : `test/cart/cart_page_test.dart` couvre le panier vide, puis l'ajout, le changement de quantité et la suppression.

J'ai fait quelques choix à ma façon :
- Le panier est en mémoire seulement, donc il est vide à chaque lancement. Je n'ai donc pas créé de repository ni de fake, contrairement au modèle de `lib/products/`.
- Il n'y a pas de bouton « Commander » depuis le panier. `lib/order/` ne gère qu'un seul produit et le code est ancien, donc je n'y ai pas touché.
- Je n'ai ajouté aucun package, et `packages/fake_api` est inchangé.

Dites-moi si vous voulez le panier persistant ou une commande depuis le panier.
