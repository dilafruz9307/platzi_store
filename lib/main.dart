import 'package:flutter/material.dart';
import 'package:platzi_store/screens/auth/auth_provider.dart';
import 'package:platzi_store/screens/cart/cart_provider.dart';
import 'package:platzi_store/screens/catalog/catalog_provider.dart';
import 'package:platzi_store/screens/favorite/favorite_provider.dart';
import 'package:platzi_store/screens/home/home_provider.dart';
import 'package:provider/provider.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const ShopApp());
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()..fetchProducts()),
        ChangeNotifierProvider(create: (_) => CatalogProvider()..fetchAll()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),

      ],
      child: MaterialApp.router(
        theme: AppTheme.light,
        routerConfig: AppRoute.router,
      ),
    );
  }
}