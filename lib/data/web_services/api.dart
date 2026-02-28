
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:rick_morty_app/helper/const.dart';

class Api {
  late Dio dio;
  // static Future<http.Response?> fetchData() async {
  //   try{
  //   final Uri  uri=Uri.parse(baseUrl+allCharacterEndpoint);
  //   final http.Response response=await http.get(uri);
  //   return response;
  //   }
  //   catch(e){
  //     print (" ****** Error at Fetching");
  //     return null;
  //   }
   
  // }

  // constraction to prepare dio
  Api(){
    BaseOptions options =BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
    );
    dio =Dio(options);
  }


  // get function from dio
  Future <Map<String,dynamic>> getAllCharacter()async{
      try{
          Response  response =await dio.get(allCharacterEndpoint);
          if (response.statusCode==200){
    return response.data ;}
    return {};
    } on DioException catch (e) {
      print("\n ********* Dio error: ${e.message}");
      return {};
    } 
    catch(e){
      print ("\n ****** Unexpected error: $e");
      return {};
    }
  }


}