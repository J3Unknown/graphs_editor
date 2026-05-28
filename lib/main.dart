import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:graphs_editor/data/services/bloc_observer.dart';
import 'package:graphs_editor/utils/routes_manager.dart';
import 'package:graphs_editor/utils/themes_manager.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: lightTheme(),
      darkTheme: darkTheme(),
      themeMode: ThemeMode.system,
      routerConfig: RoutesManager.router,
    );
  }
}