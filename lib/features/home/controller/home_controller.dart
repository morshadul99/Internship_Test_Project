import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../data/house_property.dart';

class HomeController extends GetxController {



  int selectedIndex = 0;

  detailsScreenGetIndex(int selected){

    selectedIndex = selected;

    update();
  }


  String selected = "House";
// widgets
  Widget buildCategory(String text, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        gradient: isSelected
            ? LinearGradient(
          colors: [
            Color(0xFF61BDFB),
            Color(0xFF3CA7F4),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        )
            : null,
        color: isSelected ? null : Color(0xFFF5F5F7),
        borderRadius: BorderRadius.circular(12),
        boxShadow: isSelected
            ? [
          BoxShadow(
            color: Colors.blue.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ]
            : [],
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey[600],
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  // item active or inactivate
  Widget buildCategoryItem(String text) {
    bool isSelected = (selected == text);

    return GestureDetector(
      onTap: () {
        selected = text;
        update();   // শুধু এখানে লাগবে
      },
      child: buildCategory(text, isSelected),
    );
  }




}
