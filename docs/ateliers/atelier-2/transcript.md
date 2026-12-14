# Atelier 2, les deux bugs

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `atelier-2`. Durée : 1.1 min.
Diff : [`solution.diff`](solution.diff).

## Demande

> Deux problèmes sont signalés dans l'app :
> 1. « La fiche du casque s'affiche mal. »
> 2. « Impossible de commander. »
> Pour chacun : reproduis-le dans l'app, corrige-le, puis prouve que c'est réparé en refaisant le même geste. Pour le premier, une capture avant et une capture après. Pour le second, la réponse de l'API avant et après.

## Déroulé

Je commence par explorer le projet.

- **Bash** `git ls-files | head -80 && cat CLAUDE.md 2>/dev/null; ls -a .claude 2>/dev/null`
- **Skill** `run`
- **Bash** `cat CLAUDE.md AGENTS.md; git ls-files lib test pubspec.yaml; cat lib/main.dart lib/debug_tools.dart lib/products/http_product_repository.dart lib/products/produ ...`
- **Bash** `flutter devices 2>&1 | grep •; ls packages/* tool .dart_tool/vmservice.txt; cat lib/providers.dart lib/order/order_page.dart lib/products/product_page.dart lib/ ...`
- **Bash** `cat .dart_tool/vmservice.txt; echo; ls packages/fake_api/lib/src; cat packages/fake_api/lib/src/*.dart | head -200; cat lib/products/product.dart lib/products/p ...`
- **ToolSearch** `select:mcp__marionette__connect,mcp__marionette__get_interactive_elements,mcp__marionette__tap,mcp__marionette__take_screenshots,mcp__marionette__get_logs,mcp__ ...`
- **marionette connect** `ws://127.0.0.1:<port>/<code>/ws`

Connecté à l'app déjà lancée. Je vais ouvrir la fiche du casque pour reproduire le premier problème.

- **marionette get_interactive_elements**
- **marionette tap** `product_4`
- **marionette take_screenshots**
- **marionette take_screenshots**

Problème 1 reproduit : le titre déborde de 483 px et le prix est poussé hors écran. Capture « avant » : [`avant.png`](avant.png). Je passe à la commande.

- **marionette tap** `Commander`
- **marionette enter_text** `name = Ada`
- **marionette enter_text** `email = e@example.com`
- **marionette tap** `submit`
- **marionette get_logs**
- **marionette take_screenshots**
- **Edit** `./lib/order/order_page.dart`
- **Edit** `./lib/products/product_page.dart`

Je recharge l'app, puis je refais le même geste pour la commande (même page, même saisie).

- **marionette hot_reload**
- **marionette tap** `submit`
- **marionette get_logs**
- **marionette take_screenshots**

Commande réparée : 201. Je refais maintenant le geste de la fiche du casque.

- **marionette tap** `Retour aux produits`
- **marionette tap** `product_4`
- **marionette take_screenshots**
- **Bash** `dart format lib test && flutter analyze 2>&1 | tail -5 && flutter test 2>&1 | tail -15`

Les deux problèmes sont reproduits dans l'app sur l'émulateur Android, corrigés, puis vérifiés en refaisant le même geste. `dart format`, `flutter analyze` et `flutter test` passent (13 tests).

## 1. « La fiche du casque s'affiche mal »
- **Cause :** dans `lib/products/product_page.dart`, le titre et le prix sont dans une `Row`, et le titre n'avait pas de `Expanded`. Le titre du casque, très long, dépassait de 483 px. Le prix sortait de l'écran.
- **Correction :** j'ai entouré le titre d'un `Expanded`, il passe maintenant à la ligne.
- **Avant :** la capture montre le titre coupé, la bande jaune et noire de débordement, et le prix invisible. Elle est dans [`avant.png`](avant.png).
- **Après :** après avoir ouvert de nouveau la fiche du casque (produit 4), le titre tient sur quatre lignes et « 249,90 € » est visible à droite. Capture : [`apres.png`](apres.png).

## 2. « Impossible de commander »
- **Cause :** dans `lib/order/order_page.dart`, l'app envoyait `productId`, alors que l'API attend `product_id`. J'ai fait un correctif minimal, sans réécrire cet ancien code.
- **Avant :** `POST /orders` avec `{productId: 4, quantity: 1, name: Ada, email: e@example.com}` répondait 422 `{"error":"invalid_field","field":"product_id","message":"product_id is required"}`. L'écran affichait « Une erreur est survenue ».
- **Après :** après le rechargement à chaud, j'ai appuyé de nouveau sur « Valider » avec la même saisie. `POST /orders` avec `{product_id: 4, quantity: 1, …}` répond 201 `{"number":"CMD-1001"}`. L'écran « Commande enregistrée » s'affiche avec CMD-1001.

## À noter
- Le test existant `order_page_test` ne détecte pas ce bug. Son faux adaptateur n'a pas vérifié le nom du champ. Je n'ai pas ajouté de test, à ta demande si tu veux.
- Je n'ai pas lancé `tool/reset_demo.sh`, car il efface le dossier et exige la branche `demo`. Je me suis connecté à l'app qui tournait déjà.
- Rien n'est commité. Les modifications sont dans `lib/order/order_page.dart` et `lib/products/product_page.dart`.
