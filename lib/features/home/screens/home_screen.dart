import 'package:figma_to_flutter_apps/common_widgets/icons.dart';
import 'package:figma_to_flutter_apps/features/home/controller/home_controller.dart';
import 'package:figma_to_flutter_apps/features/home/screens/property_details_screen.dart';
import 'package:figma_to_flutter_apps/routes/route_names.dart';
import 'package:figma_to_flutter_apps/utils/app_colors.dart';
import 'package:figma_to_flutter_apps/utils/dimentions.dart';
import 'package:figma_to_flutter_apps/utils/font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../common_widgets/cusom_chip.dart';
import '../../../data/house_property.dart';
import '../../../routes/routes.dart';
import '../../../utils/images.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final HomeController homeController = Get.put(HomeController());



  @override
  Widget build(BuildContext context) {

    return GetBuilder<HomeController>(builder: (controller){

      return Scaffold(

        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.secondary_color,

        body: SafeArea(
          child: Container(

              padding: EdgeInsets.all(Diementions.paddingSizeDefault),
              width: double.infinity,

              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [





                      InkWell(
                        onTap: () {

                          Get.toNamed(Routes.profile);

                        },
                        child: Column(

                          children: [

                            Text("Location",style: ralewayRegular.copyWith(fontSize: 12,color: AppColors.search_icon_color),),
                            Text("Jakarta",style: ralewayMedium.copyWith(fontSize: 20,color: AppColors.black_color,fontWeight: FontWeight.w500),),

                          ],
                        ),
                      ),

                      Icon(AppIcons.arrow_up,color: AppColors.search_icon_color,),

                      Spacer(),
                     
                      Image(image: AssetImage("${Images.notification}"),)
                      
                    ],
                  ),

                  SizedBox(height: 16,),
                  Row(
                    children: [
                      Expanded(
                        flex: 20,
                        child: Container(

                          height: Get.height*0.050,
                          decoration: BoxDecoration(
                            color: AppColors.text_color,
                            borderRadius: BorderRadius.circular(Diementions.radiusLarge),


                          ),
                          child: TextField(


                            decoration: InputDecoration(

                                contentPadding: EdgeInsets.fromLTRB(16, 0, 10, 12),
                                hintText: "Search address,or near you",
                                hintStyle: ralewayRegular.copyWith(color: AppColors.search_hintext_color,fontSize: 12),
                                border: InputBorder.none,
                                prefixIcon: Icon(AppIcons.search,color: AppColors.search_icon_color,)

                            ),

                          ),
                        ),
                      ),

                      SizedBox(width: 10,),
                      Expanded(
                        flex: 3,
                        child: Container(
                          height: Get.height*0.050,
                          width: Get.width*0.050,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [

                              AppColors.button_color_1,
                              AppColors.button_color_2,


                            ],

                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft

                            ),
                            borderRadius: BorderRadius.circular(Diementions.radiusLarge),
                          ),
                          child: Center(
                            child: Image(image: AssetImage("${Images.filter}"))
                          ),
                        ),
                      ),


                    ],
                  ),

                  SizedBox(height: 12,),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        controller.buildCategory("House", true),
                        SizedBox(width: 10),
                        controller.buildCategory("Apartment", false),
                        SizedBox(width: 10),
                        controller.buildCategory("Hotel", false),
                        SizedBox(width: 10),
                        controller.buildCategory("Villa", false),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 16,),



                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Text("Near for you",style: ralewayMedium.copyWith(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.black_color),),
                      Text("See more",style: ralewayMedium.copyWith(fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.search_hintext_color),),


                    ],
                  ),

                  SizedBox(height: 14,),

                  // horizontal listview start now

                  SizedBox(
                    height: 250,
                    child: ListView.builder(

                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: houseList.length,
                        itemBuilder: (context,index){

                        var houseShow = houseList[index];

                      return InkWell(

                        onTap: () {

                          // Zoom drawer closed
                          ZoomDrawer.of(context)?.close();
                          homeController.detailsScreenGetIndex(index);
                          Get.to(() => PropertyDetailsScreen());
                        },
                        child: Padding(
                          padding: EdgeInsetsGeometry.only(right: Diementions.paddingSizeDefault),
                          child: Container(
                            width: 220,
                            decoration: BoxDecoration(



                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Stack(
                                children: [
                                  // Background Image
                                  Image(image: AssetImage("${houseShow.imageUrl}"),fit: BoxFit.cover,height: double.infinity,width: 220,),


                                  Positioned(
                                    top: 10,
                                    right: 10,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 12,vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.4),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        children: [

                                          Image.asset("${Images.vector}",height: 24,width: 24,),
                                          Text("18.5 km",style: TextStyle(fontSize: 12,color: AppColors.white_color,))

                                        ],
                                      )
                                    ),
                                  ),


                                  Positioned(

                                    bottom: 10,
                                      left: 15,
                                      child : Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Text(houseShow.name??"",style: ralewayMedium.copyWith(fontWeight: FontWeight.w500,fontSize: 16,color: AppColors.white_color),),
                                      Text(houseShow.location??"",style: ralewayMedium.copyWith(fontWeight: FontWeight.w400,fontSize: 12,color: AppColors.house_subtext_color),),




                                    ],
                                  ))


                                ],
                              ),
                            ),
                          ),
                        ),
                      );





                        }),
                  ),


                  SizedBox(height: 12,),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Best for you",style: ralewayMedium.copyWith(color: AppColors.black_color,fontSize: 16),),
                      Text("See more",style: ralewayRegular.copyWith(color: AppColors.search_hintext_color,fontSize: 12,fontWeight: FontWeight.w400
                      ),),
                    ],
                  ),

                  SizedBox(height: 12,),


                  // listview vertical start now
                  Expanded(

                      child: ListView.builder(


                        itemCount: houseList.length,
                          itemBuilder: (context,index){

                          var house = houseList[index];
                            return InkWell(

                              onTap: () {

                                // Zoomdrawer closed
                                ZoomDrawer.of(context)?.close();
                                homeController.detailsScreenGetIndex(index);
                                Get.to(() => PropertyDetailsScreen()); // details এ যাও


                              },

                              child: Card(
                                color: AppColors.secondary_color,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(10),
                                ),
                                margin: EdgeInsetsGeometry.only(bottom: Diementions.paddingSizeDefault),
                                child: Row(
                                  children: [

                                    ClipRRect(

                                        child: Image(image: AssetImage("${house.imageUrl}"),height: 74,width: 74,fit: BoxFit.cover,),

                                      borderRadius: BorderRadiusGeometry.circular(10),
                                    ),

                                    SizedBox(width: 12,),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [

                                        Text(house.name??"",style: ralewayMedium.copyWith(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.black_color),),
                                        Text("Rp. ${house.price.toString()??""}",style: ralewayMedium.copyWith(fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.primary_color),),

                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [


                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Image.asset("${Images.bedroom}"),
                                                SizedBox(width: 10,),
                                                Text("${house.bedrooms??""} Bedrooms",style: TextStyle(color: AppColors.search_hintext_color,fontSize: 12,fontWeight: FontWeight.w400),)
                                              ],
                                            ),
                                            SizedBox(width: 10,),

                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Image.asset("${Images.bathroom}"),
                                                SizedBox(width: 10,),
                                                Text("${house.bathrooms??" "} Bathroom",style: TextStyle(color: AppColors.search_hintext_color,fontSize: 12,fontWeight: FontWeight.w400),)
                                              ],
                                            ),



                                          ],
                                        )



                                      ],
                                    )


                                  ],

                                ),
                              ),
                            );

                  })

                  )



                ],
              )
          ),
        ),

      );



    });

  }
}
