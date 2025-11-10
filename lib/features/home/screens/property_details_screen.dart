import 'package:figma_to_flutter_apps/common_widgets/icons.dart';
import 'package:figma_to_flutter_apps/data/house_property.dart';
import 'package:figma_to_flutter_apps/features/home/controller/home_controller.dart';
import 'package:figma_to_flutter_apps/utils/app_colors.dart';
import 'package:figma_to_flutter_apps/utils/dimentions.dart';
import 'package:figma_to_flutter_apps/utils/font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';


class PropertyDetailsScreen extends StatefulWidget {
  const PropertyDetailsScreen({super.key});

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  @override
  Widget build(BuildContext context) {

    return GetBuilder<HomeController>(builder: (controller){

      var data = houseList[controller.selectedIndex];
      return Scaffold(


        body: Container(

          width: double.infinity,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Stack(
                
                children: [
                  Image(image: AssetImage("${data.imageUrl}"),height: 250,width: double.infinity,fit: BoxFit.cover,),
                  
                  
                  Positioned(

                    top: 15,
                      left: 15,
                      child:InkWell(

                        onTap: () {

                          Get.back();
                        },
                        child: Container(
                          padding: EdgeInsets.all(5),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(13),
                            color: Colors.black45
                          ),
                          child: Row(
                            children: [

                              Icon(AppIcons.arrow_back,color: AppColors.white_color,size: 16,),
                              Text("Back",style: ralewayRegular.copyWith(color: AppColors.white_color)),

                            ],
                          ),
                        ),
                      )

                  )
                ],
              ),

              SizedBox(height: 16,),

              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                  
                    padding: EdgeInsetsGeometry.symmetric(horizontal: Diementions.paddingSizeDefault),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                  
                  
                        Text(data.name??"",style: ralewayMedium.copyWith(color: AppColors.text_color1,fontWeight: FontWeight.w700,fontSize: Diementions.fontSizeOverLarge)),
                  
                        SizedBox(height: 5,),
                  
                        Text("Price/year : ${data.price??"".toString()}",style: ralewayMedium.copyWith(color: AppColors.text_color1,fontSize:Diementions.fontSizeLarge ),),
                        SizedBox(height: 5,),
                  
                  
                        Row(
                          children: [
                  
                            Icon(TablerIcons.location_check,color: AppColors.primary_color,),
                  
                            SizedBox(width: 5,),
                            Text(data.location??"",style: ralewayMedium.copyWith(color: AppColors.text_color1,fontWeight: FontWeight.w500,fontSize: Diementions.fontSizeLarge))
                          ],
                        ),
                        SizedBox(height: 8,),
                  
                  
                        Text("Descriptions :  ${data.descriptions}",style: ralewayMedium.copyWith(fontSize: Diementions.fontSizeLarge,color: AppColors.text_color1),),
                  
                        SizedBox(height: 16,),
                  
                        Text("Owner/Agent Details",style: ralewayMedium.copyWith(fontSize: Diementions.fontSizeOverLarge,color: AppColors.text_color1,),),
                        SizedBox(height: 10,),
                  
                        Text("Agent Name : ${data.agentName??""}",style: ralewayRegular.copyWith(color: AppColors.text_color1),),
                  
                        SizedBox(height: 5,),
                  
                        Text("Agency : ${data.agency??""}",style: ralewayRegular.copyWith(color: AppColors.text_color1),),
                  
                        SizedBox(height: 5,),
                  
                        Text("Contact : ${data.contact??""}",style: ralewayRegular.copyWith(color: AppColors.text_color1),),
                        SizedBox(height: 5,),
                  
                        Text("Email : ${data.email??""}",style: ralewayRegular.copyWith(color: AppColors.text_color1),),
                  

                        SizedBox(height: 16,),

                        MaterialButton(
                          onPressed: (){},

                          minWidth: double.infinity,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),
                          color: AppColors.primary_color,
                        child: Text("Book Now",style: ralewayMedium.copyWith(color: AppColors.white_color),),),

                        SizedBox(height: 16,),












                      ],
                    ),
                  ),
                ),
              )







            ],
          ),
        ),

      );


    });

  }
}
