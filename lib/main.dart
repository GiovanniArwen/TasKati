import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:taskati_app/core/utils/themes.dart';
import 'package:taskati_app/features/intro/splash/splash.dart';
import 'package:taskati_app/logic/services/local_helper.dart';


Future<void> main() async {
 await Hive.initFlutter();
 await LocalHelper.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: LocalHelper.userbox.listenable(),
      builder: (context, box, child) {
        bool isDark = LocalHelper.getData(LocalHelper.isdark)??false;
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: isDark? ThemeMode.dark : ThemeMode.light,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          home: SplashScreen(),
        );
      }
    );
  }


}
