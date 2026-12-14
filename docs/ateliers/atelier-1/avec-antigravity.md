# Favoris, avec `AGENTS.md`, dans Antigravity CLI

Antigravity CLI 1.5.30, Gemini 4 Hydrogen (High), le 14 décembre 2026. Départ : branche `atelier-1`. Durée : 3.4 min.
Diff : [`avec-antigravity.diff`](avec-antigravity.diff).

## Demande

> Ajoute des favoris : un cœur sur chaque produit, et une page qui liste les produits favoris. Garde-les en mémoire, sans les enregistrer sur l'appareil.

## Déroulé

- **run_command** `find lib test -type f | sort`
- **read_file** `<skills personnels>/flutter-ui-essentials/SKILL.md`
- **read_file** `./pubspec.yaml`
- **read_file** `./lib/app.dart`
- **read_file** `./lib/providers.dart`
- **read_file** `./lib/router.dart`
- **read_file** `./lib/products/product.dart`
- **read_file** `./lib/products/product_repository.dart`
- **read_file** `./lib/products/products_notifier.dart`
- **read_file** `./lib/products/product_provider.dart`
- **read_file** `./lib/products/products_page.dart`
- **read_file** `./lib/products/product_tile.dart`
- **read_file** `./lib/products/product_page.dart`
- **read_file** `./lib/products/price_format.dart`
- **read_file** `./test/pump_app.dart`
- **read_file** `./test/fakes/fake_product_repository.dart`
- **read_file** `./test/products/products_page_test.dart`
- **read_file** `./test/products/product_page_test.dart`
- **read_file** `./test/products/products_notifier_test.dart`
- **read_file** `./lib/main.dart`
- **read_file** `./lib/debug_tools.dart`
- **read_file** `./lib/widgets/error_view.dart`
- **read_file** `./analysis_options.yaml`
- **read_file** `./test/products/long_title_test.dart`
- **run_command** `flutter test`
- **manage_task**
- **update_steps**
- **write_file** `./lib/favorites/favorite_repository.dart`
- **write_file** `./lib/favorites/in_memory_favorite_repository.dart`
- **edit_file** `./lib/providers.dart`
- **update_steps**
- **write_file** `./lib/favorites/favorites_notifier.dart`
- **write_file** `./lib/favorites/favorite_button.dart`
- **write_file** `./lib/widgets/bottom_padding.dart`
- **write_file** `./lib/products/product_list_tile.dart`
- **update_steps**
- **write_file** `./lib/favorites/favorites_page.dart`
- **edit_file** `./lib/router.dart`
- **edit_file** `./lib/products/products_page.dart`
- **edit_file** `./lib/products/product_page.dart`
- **read_file** `./lib/products/product_page.dart`
- **edit_file** `./lib/products/product_page.dart`
- **update_steps**
- **write_file** `./test/fakes/fake_favorite_repository.dart`
- **edit_file** `./test/pump_app.dart`
- **write_file** `./test/favorites/favorites_notifier_test.dart`
- **write_file** `./test/favorites/favorites_page_test.dart`
- **edit_file** `./test/products/products_page_test.dart`
- **edit_file** `./test/products/products_page_test.dart`
- **edit_file** `./test/products/product_page_test.dart`
- **edit_file** `./test/products/product_page_test.dart`
- **update_steps**
- **run_command** `dart format lib test && flutter analyze && flutter test`
- **update_steps**
- **run_command** `git status --short`

Les favoris en mémoire ont été ajoutés sur le modèle de `lib/products/` :

### Changements effectués
- **Repository & provider** :
  - `lib/favorites/favorite_repository.dart` : interface `FavoriteRepository` (`fetchFavoriteIds`, `toggleFavorite`).
  - `lib/favorites/in_memory_favorite_repository.dart` : implémentation `InMemoryFavoriteRepository` conservant les identifiants uniquement en mémoire.
  - `lib/providers.dart` : déclaration de `favoriteRepositoryProvider`.
- **Notifier & UI** :
  - `lib/favorites/favorites_notifier.dart` : `FavoritesNotifier` et `favoritesProvider` délégant lecture et bascule au repository.
  - `lib/favorites/favorite_button.dart` : widget `FavoriteButton` affichant le cœur (`Icons.favorite` / `Icons.favorite_border`) et son info-bulle en français.
  - `lib/products/product_list_tile.dart` : ligne produit partagée `ProductListTile` incluant `FavoriteButton`.
  - `lib/products/products_page.dart` : cœur sur chaque produit et bouton d'accès aux favoris dans l'`AppBar`.
  - `lib/products/product_page.dart` : `FavoriteButton` dans l'`AppBar` de la fiche produit.
  - `lib/favorites/favorites_page.dart` et `lib/router.dart` : `FavoritesPage` sur la route `/favorites` (état vide, chargement, erreur avec réessai, liste des favoris ouvrant la fiche produit).
- **Tests** :
  - `test/fakes/fake_favorite_repository.dart` et `test/pump_app.dart`.
  - `test/favorites/favorites_notifier_test.dart`, `test/favorites/favorites_page_test.dart`, `test/products/products_page_test.dart` et `test/products/product_page_test.dart`.

### Règles UI appliquées et ajouts (`flutter-ui-essentials`)
- Pas de `SafeArea` autour des listes défilantes ; utilisation de `BottomPadding.of(context)` sur `ProductsPage`, `ProductPage` et `FavoritesPage`.
- Ajout d'un `Scrollbar` autour des listes défilantes verticales dans `ProductsPage`, `ProductPage` et `FavoritesPage`.
- Réutilisation du formateur de prix existant `formatPrice` via `ProductListTile`.
- Widget ajouté : `lib/widgets/bottom_padding.dart` (`BottomPadding`), aucun package ajouté.

### Vérifications
- `dart format lib test` : 42 fichiers formatés.
- `flutter analyze` : `No issues found!`.
- `flutter test` : 24/24 tests passés.
