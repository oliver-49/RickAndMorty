import 'package:rick_morty_app/data/models/response_model.dart';
import 'package:rick_morty_app/data/web_services/api.dart';

class CharactersRepository {
  final Api api;
  CharactersRepository (this.api);

  Future <ResponseModel>  getAllCharacter()async{
    final characters=await api.getAllCharacter();
    return ResponseModel.fromJson(characters);
  }

}