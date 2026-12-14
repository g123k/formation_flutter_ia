# La démo

Claude Code 2.1.346, Sonnet 5.5, le 14 décembre 2026. Départ : branche `demo`. Durée : 1.0 min.
Diff : [`solution.diff`](solution.diff).

## Demande

> Sur la page de commande, le bouton + ne fait rien. Reproduis le problème dans l'app, corrige-le, puis prouve que ça marche.

## Déroulé

- **Bash** `git ls-files | head -50 && ls .claude 2>/dev/null; grep -rn "Icons.add" lib | head`
- **ToolSearch** `select:mcp__marionette__connect,mcp__marionette__get_interactive_elements,mcp__marionette__tap,mcp__marionette__take_screenshots,mcp__marionette__hot_reload,mcp ...`
- **Read** `./lib/order/order_page.dart`
- **Bash** `cat CLAUDE.md; ls lib lib/order; grep -n marionette pubspec.yaml lib/main.dart; xcrun simctl list devices booted` (refusé)
- **Bash** `cat CLAUDE.md; ls lib; grep -n marionette pubspec.yaml lib/main.dart`
- **Bash** `cat AGENTS.md lib/main.dart lib/debug_tools.dart; xcrun simctl list devices booted; flutter devices` (refusé)
- **Bash** `cat AGENTS.md lib/main.dart lib/debug_tools.dart`
- **Bash** `flutter devices`

Je lance l'app sur l'émulateur Android pour reproduire le bug avant de corriger.

- **Bash** `rm -f .dart_tool/vmservice.txt && flutter run -d emulator-5554 --vmservice-out-file=.dart_tool/vmservice.txt > /tmp/flutter_run.log 2>&1` (refusé)
- **Bash** `for i in $(seq 1 100); do [ -s .dart_tool/vmservice.txt ] && break; sleep 3; done; cat .dart_tool/vmservice.txt; tail -5 /tmp/flutter_run.log` (refusé)

Les redirections vers `/tmp` demandent une approbation. Je mets le log dans le projet.

- **Bash** `rm -f .dart_tool/vmservice.txt && flutter run -d emulator-5554 --vmservice-out-file=.dart_tool/vmservice.txt > .dart_tool/run.log 2>&1`
- **Monitor** `until [ -s ./.dart_tool/vmservice.txt ]; do sleep 3; done; cat ./.dart_tool/vmservice.txt`

L'app est en cours de build. J'attends l'adresse du VM Service.

- **marionette connect** `ws://127.0.0.1:<port>/<code>/ws`
- **marionette get_interactive_elements**
- **marionette tap** `product_1`
- **marionette get_interactive_elements**
- **marionette get_interactive_elements**
- **marionette tap** `Commander`
- **marionette tap** `quantity_plus`
- **marionette get_interactive_elements**
- **Edit** `./lib/order/order_page.dart`
- **marionette hot_reload**
- **marionette get_interactive_elements**
- **marionette tap** `quantity_plus`
- **marionette get_interactive_elements**
- **marionette take_screenshots**
- **Bash** `dart format lib test && flutter analyze && flutter test`

Le bouton + de la page de commande incrémente maintenant la quantité.

**Cause.** À `lib/order/order_page.dart:100`, le bouton faisait `onPressed: () => _quantity++`. La valeur changeait en mémoire, mais sans `setState` l'écran n'était pas reconstruit, donc rien ne s'affichait.

**Reproduction.** J'ai lancé l'app sur l'émulateur Android, ouvert « Clavier mécanique », puis « Commander ». Après un tap sur `quantity_plus`, la quantité restait à « 1 » et le bouton - restait grisé.

**Correction.** `onPressed: () => setState(() => _quantity++)`, comme pour le bouton -.

**Preuve.**
- Après un hot reload, un tap sur + fait passer la quantité de 2 à 3 (lue dans l'arbre de l'app et sur la capture d'écran). Le bouton - est actif.
- Le compteur partait de 2 et non de 1 parce que mon premier tap, avant la correction, avait modifié la valeur sans redessiner l'écran.
- `dart format` et `flutter analyze` ne signalent rien, et les 14 tests de `flutter test` passent.

Je n'ai pas ajouté de test de widget pour le bouton +. Aucun des tests existants ne couvre la quantité, d'où le bug passé inaperçu. Je peux en ajouter un dans `test/order/order_page_test.dart` si vous voulez.

L'app tourne toujours en arrière-plan sur l'émulateur. Je n'ai rien commité.

Cette notification indique que le processus `flutter run` s'est arrêté (code 0). L'app ne tourne donc plus sur l'émulateur, contrairement à ce que j'avais écrit dans mon dernier message. Cela ne remet pas en cause la vérification : elle a été faite avant l'arrêt, et le code corrigé est bien dans `lib/order/order_page.dart`.
