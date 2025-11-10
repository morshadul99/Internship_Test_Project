import 'package:figma_to_flutter_apps/utils/app_colors.dart';
import 'package:figma_to_flutter_apps/utils/font_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/drawer_controller.dart';

class MenuScreen extends StatelessWidget {
  final drawerController = Get.find<DrawerControllerX>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: AppColors.primary_color,
      body: Container(
        decoration: BoxDecoration(

        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

           Padding(
             padding: const EdgeInsets.only(top: 60,left: 10),
             child: Column(
               children: [
                 menuItem("Home", 0,Icons.home,),
                 SizedBox(height: 20),


                 menuItem("Profile", 1,Icons.personal_injury_outlined,),
                 SizedBox(height: 20),



                 menuItem("Nearby", 2,Icons.location_on_outlined,),
                 SizedBox(height: 20),

               ],
             ),
           ),
            Container(
              height: 1,
              color: Colors.white,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Column(
                children: [
                  menuItem("Bookmark", 3,Icons.bookmark,),
                  SizedBox(height: 20),


                  menuItem("Notification", 4,Icons.notifications_rounded,),
                  SizedBox(height: 20),



                  menuItem("Message", 5,Icons.message,),
                  SizedBox(height: 20),

                ],
              ),
            ),
            Container(
              height: 1,
              color: Colors.white,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Column(
                children: [
                  menuItem("Setting", 6,Icons.settings,),
                  SizedBox(height: 20),
                  menuItem("Help", 0,Icons.help_outline_outlined,),
                  SizedBox(height: 20),
                  menuItem("Logout", 7,Icons.power_settings_new,),
                  SizedBox(height: 20),



                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget menuItem(String text, int index,IconData leadingIcon) {
    return GestureDetector(
      onTap: () {
        drawerController.changePage(index);
        Get.back(); // drawer close
      },
      child: ListTile(
        
        leading: Icon(leadingIcon,color: AppColors.white_color,),
        title: Text("${text}",style: ralewayRegular.copyWith(color: AppColors.white_color,fontSize: 16,fontWeight: FontWeight.w400),),
      )
    );
  }
}
