import 'package:flutter/material.dart';

import 'core/route/app_routes.dart';
import 'core/route/routes.dart';


class StoreApp extends StatelessWidget {
  const StoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Store App',
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.login,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
