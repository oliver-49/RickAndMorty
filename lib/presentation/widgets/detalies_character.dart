// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:rick_morty_app/helper/app_color.dart' show AppColor;

class DetaliesCharacter extends StatelessWidget {
   String title;
   String vale;

  DetaliesCharacter({
    Key? key,
    required this.title,
    required this.vale, 
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
    //     style: TextStyle(
    //   height: 1.6, 
    // ),
        children: [
        TextSpan(
          text: title+' : ' , 
          style: TextStyle(
            color: AppColor.myWhitew,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          
             

          )
        ), TextSpan(
          text: vale, 
          style: TextStyle(
            color: AppColor.myWhitew,
            fontSize: 16

          )
        ),
      ]

    ));
    
  }
}
