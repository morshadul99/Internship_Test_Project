import 'package:figma_to_flutter_apps/features/home/screens/home_screen.dart';
import 'package:figma_to_flutter_apps/features/home/screens/property_details_screen.dart';
import 'package:figma_to_flutter_apps/features/home/screens/user_profile_screen.dart';
import 'package:figma_to_flutter_apps/routes/routes.dart';
import 'package:get/get.dart';

class RouteNames{

  static appRoutes() => [


    GetPage(
        name: Routes.home ,
        page: ()=>HomeScreen(),
    ),

    GetPage(

        name: Routes.profile,
        page: ()=>UserProfileScreen()
    ),

    GetPage(

        name: Routes.details,
        page: ()=>PropertyDetailsScreen()
    ),




  ];

}