import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'order/confirmation_page.dart';
import 'order/order_page.dart';
import 'products/product_page.dart';
import 'products/products_page.dart';

GoRouter createRouter({String initialLocation = '/'}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) =>
            const ProductsPage(),
        routes: <RouteBase>[
          GoRoute(
            path: 'products/:id',
            builder: (BuildContext context, GoRouterState state) =>
                ProductPage(productId: state.pathParameters['id']!),
            routes: <RouteBase>[
              GoRoute(
                path: 'order',
                builder: (BuildContext context, GoRouterState state) =>
                    OrderPage(productId: state.pathParameters['id']!),
              ),
            ],
          ),
          GoRoute(
            path: 'confirmation/:number',
            builder: (BuildContext context, GoRouterState state) =>
                ConfirmationPage(number: state.pathParameters['number']!),
          ),
        ],
      ),
    ],
  );
}
