import 'package:bookai/core/routes/routes.dart';
import 'package:bookai/core/services/dio/dio_provider.dart';
import 'package:bookai/core/services/local/shared_pref.dart';
import 'package:bookai/core/style/themes.dart';
import 'package:bookai/feature/splash/splash_screen.dart';
import 'package:flutter/material.dart';

// void main() {
//   runApp(const MainApp());
// }

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: AppThemes.lightTheme,
//       home: SplashScreen(),
//     );
//   }
// }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DioProvider.init();
  await SharedPref.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: Routes.routes,
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
    );
  }
}
