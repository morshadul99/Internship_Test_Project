import 'package:figma_to_flutter_apps/common_widgets/icons.dart';
import 'package:figma_to_flutter_apps/data/house_property.dart';
import 'package:figma_to_flutter_apps/utils/app_colors.dart';
import 'package:figma_to_flutter_apps/utils/font_style.dart';
import 'package:figma_to_flutter_apps/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../utils/dimentions.dart';


class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      // appBar: AppBar(
      //   backgroundColor: AppColors.primary_color,
      //   leading: IconButton(onPressed: (){
      //
      //     Get.back();
      //
      //   }, icon: Icon(AppIcons.arrow_back,color: AppColors.white_color,)),
      //   title: Text("Profile",style: ralewayMedium.copyWith(color: AppColors.white_color,fontWeight: FontWeight.w700),),
      // ),
      
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Diementions.paddingSizeDefault,vertical: Diementions.paddingSizeDefault),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [



            Align(
              alignment: Alignment.center,
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage("${Images.house1}"),
                  ),

                  Positioned(

                    right: 4,
                      bottom: 5,
                      child: Icon(Icons.camera_alt_outlined,color: AppColors.search_hintext_color,))
                ],
              )
            ),

            SizedBox(height: 16,),
            Text("Md Morsadul Islam",style: ralewayMedium.copyWith(fontSize: 22,color: AppColors.text_color1),),

            Text("mdmorshadulislam275@gmail.com",style: ralewayRegular.copyWith(fontSize: 14,color: AppColors.search_icon_color),),

            SizedBox(height: 10,),

            MaterialButton(onPressed: (){},
            color:AppColors.primary_color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(13),
              ),
            child: Text("Edit Profile",style: ralewayMedium.copyWith(color: Colors.white),),),

            SizedBox(height: 16,),

            Expanded(
              child: SingleChildScrollView(
                child: Column(

                  children: [


                    Text("Book Marks Houses",style: ralewayMedium.copyWith(fontSize: 20),),

                    SizedBox(height: 12,),

                    Card(
                      color: AppColors.secondary_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                      margin: EdgeInsetsGeometry.only(bottom: Diementions.paddingSizeDefault),
                      child: Row(
                        children: [

                          ClipRRect(

                            child: Image(image: AssetImage("${houseList[0].imageUrl}"),height: 74,width: 74,fit: BoxFit.cover,),

                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),

                          SizedBox(width: 12,),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(houseList[0].name??"",style: ralewayMedium.copyWith(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.black_color),),
                              Text("Rp. ${houseList[0].price.toString()??""}",style: ralewayMedium.copyWith(fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.primary_color),),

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
                                      Text("${houseList[0].bedrooms??""} Bedrooms",style: TextStyle(color: AppColors.search_hintext_color,fontSize: 12,fontWeight: FontWeight.w400),)
                                    ],
                                  ),
                                  SizedBox(width: 10,),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Image.asset("${Images.bathroom}"),
                                      SizedBox(width: 10,),
                                      Text("${houseList[0].bathrooms??" "} Bathroom",style: TextStyle(color: AppColors.search_hintext_color,fontSize: 12,fontWeight: FontWeight.w400),)
                                    ],
                                  ),



                                ],
                              )



                            ],
                          )


                        ],

                      ),
                    ),
                    SizedBox(height: 10,),
                    Card(
                      color: AppColors.secondary_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                      margin: EdgeInsetsGeometry.only(bottom: Diementions.paddingSizeDefault),
                      child: Row(
                        children: [

                          ClipRRect(

                            child: Image(image: AssetImage("${houseList[0].imageUrl}"),height: 74,width: 74,fit: BoxFit.cover,),

                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),

                          SizedBox(width: 12,),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(houseList[0].name??"",style: ralewayMedium.copyWith(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.black_color),),
                              Text("Rp. ${houseList[0].price.toString()??""}",style: ralewayMedium.copyWith(fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.primary_color),),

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
                                      Text("${houseList[0].bedrooms??""} Bedrooms",style: TextStyle(color: AppColors.search_hintext_color,fontSize: 12,fontWeight: FontWeight.w400),)
                                    ],
                                  ),
                                  SizedBox(width: 10,),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Image.asset("${Images.bathroom}"),
                                      SizedBox(width: 10,),
                                      Text("${houseList[0].bathrooms??" "} Bathroom",style: TextStyle(color: AppColors.search_hintext_color,fontSize: 12,fontWeight: FontWeight.w400),)
                                    ],
                                  ),



                                ],
                              )



                            ],
                          )


                        ],

                      ),
                    ),
                    SizedBox(height: 10,),
                    Card(
                      color: AppColors.secondary_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                      margin: EdgeInsetsGeometry.only(bottom: Diementions.paddingSizeDefault),
                      child: Row(
                        children: [

                          ClipRRect(

                            child: Image(image: AssetImage("${houseList[0].imageUrl}"),height: 74,width: 74,fit: BoxFit.cover,),

                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),

                          SizedBox(width: 12,),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(houseList[0].name??"",style: ralewayMedium.copyWith(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.black_color),),
                              Text("Rp. ${houseList[0].price.toString()??""}",style: ralewayMedium.copyWith(fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.primary_color),),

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
                                      Text("${houseList[0].bedrooms??""} Bedrooms",style: TextStyle(color: AppColors.search_hintext_color,fontSize: 12,fontWeight: FontWeight.w400),)
                                    ],
                                  ),
                                  SizedBox(width: 10,),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Image.asset("${Images.bathroom}"),
                                      SizedBox(width: 10,),
                                      Text("${houseList[0].bathrooms??" "} Bathroom",style: TextStyle(color: AppColors.search_hintext_color,fontSize: 12,fontWeight: FontWeight.w400),)
                                    ],
                                  ),



                                ],
                              )



                            ],
                          )


                        ],

                      ),
                    ),
                    SizedBox(height: 10,),


                    ListTile(

                      leading: Image(image: AssetImage("${Images.notification}")),
                      title: Text("Notification settings",style: ralewayMedium,),

                    ),

                    ListTile(

                      leading: Icon(AppIcons.settings),
                      title: Text("System settings",style: ralewayMedium,),

                    ),
                    ListTile(

                      leading: Icon(AppIcons.logut),
                      title: Text("Logout",style: ralewayMedium,),

                    ),


                  ],
                ),
              ),
            )



          ],
        ),
      ),
    );
  }
}
