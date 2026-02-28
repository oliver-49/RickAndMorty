import 'package:flutter/material.dart';
import 'package:rick_morty_app/data/models/character_model.dart';
import 'package:rick_morty_app/helper/app_color.dart';
import 'package:rick_morty_app/helper/const.dart';

class CarachterCard extends StatelessWidget {

  late CharacterModel Character;

    CarachterCard( this.Character,{super.key,});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:double.infinity,
      margin: EdgeInsets.fromLTRB(8, 8, 8, 8),
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColor.myWhitew,
        borderRadius:BorderRadius.circular(8) 
      ),
      child: InkWell(
                onTap: () => Navigator.pushNamed(context, detaliesCharacterScreens,arguments: Character ),
        child: GridTile(child: 
        Hero(
          tag: Character.id,
          child: Container(
            color: AppColor.myGrey,
            child: Character.image.isNotEmpty?
            FadeInImage.assetNetwork(placeholder: 'assets/images/Loading_Dots_In_Yellow.gif', image: Character.image,fit:BoxFit.cover)
            :
            Image.asset('assets/images/empty_person.png'),
          
          
            
          ),
        ),
        footer: Container(
          color: Colors.black54,
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
          alignment: Alignment.center,
          child: Text("${Character.name}",
          style: TextStyle(
            height: 1.3,
            fontSize: 16,
            color: AppColor.myWhitew,
            fontWeight: FontWeight.bold
          ),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          textAlign: TextAlign.center,
        
          )
        ),
        ),
      ),
    );
  }
}