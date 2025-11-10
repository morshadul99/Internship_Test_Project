import 'package:figma_to_flutter_apps/features/home/screens/drawer_page.dart';
import 'package:figma_to_flutter_apps/features/home/screens/home_screen.dart';
import 'package:figma_to_flutter_apps/routes/route_names.dart';
import 'package:figma_to_flutter_apps/routes/routes.dart';
import 'package:figma_to_flutter_apps/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();
  // Hide status bar completely
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(

      debugShowCheckedModeBanner: false,

      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary_color),
      ),
      home: DrawerPage(),
    );
  }
}
