import 'package:rick_morty_app/data/models/character_model.dart';

class ResponseModel {
  late Map<String,dynamic> info;
  late List <CharacterModel> results;

  ResponseModel.fromJson(Map<String,dynamic> json){
    this.info=json['info'];
    this.results= List <CharacterModel>.from(
        json['results'].map((e)=>CharacterModel.fromJson(e))
              
    );
  }
}