import 'package:figma_to_flutter_apps/features/home/screens/home_screen.dart';
import 'package:figma_to_flutter_apps/features/home/screens/property_details_screen.dart';
import 'package:figma_to_flutter_apps/features/home/screens/user_profile_screen.dart';
import 'package:figma_to_flutter_apps/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';

import '../controller/drawer_controller.dart';
import 'menu_screen.dart';

class DrawerPage extends StatelessWidget {
  final drawerController = Get.put(DrawerControllerX());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return ZoomDrawer(
        controller: ZoomDrawerController(), // যদি তোমার আলাদা controller থাকে, ঐটা দিয়েও দিতে পারো
        borderRadius: 30,
        angle: 0,
        showShadow: false,
        slideWidth: MediaQuery.of(context).size.width * 0.65,

        // important: menu background color (this paints the left menu background)
        menuBackgroundColor: AppColors.primary_color,

        // this paints the drawer shadow background area (the gap area) — set same blue
        drawerShadowsBackgroundColor: Colors.blue,

        // overlay that covers the mainScreen when drawer is open

        // mainScreenOverlayColor: Colors.blue,

        // how the overlay is blended — srcATop will put the blue over the main screen cleanly
        overlayBlend: BlendMode.srcATop,
        // optional: remove blur/opacity if set elsewhere
        overlayBlur: 0.0,

        // keep shadow layers transparent
        shadowLayer1Color: Colors.transparent,
        shadowLayer2Color: Colors.transparent,

        menuScreen: MenuScreen(),
        mainScreen: _getScreen(drawerController.currentPage.value),
      );
    });
  }

  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return HomeScreen();
      case 1:
        return UserProfileScreen();
      default:
        return HomeScreen();
    }
  }
}
