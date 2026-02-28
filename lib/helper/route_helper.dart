import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty_app/business_logic/cubit/characters_cubit.dart';
import 'package:rick_morty_app/business_logic/user/user_cubit.dart';
import 'package:rick_morty_app/data/models/character_model.dart';
import 'package:rick_morty_app/data/repo/characters_repository%20.dart';
import 'package:rick_morty_app/data/repo/user_repo.dart';
import 'package:rick_morty_app/data/web_services/api.dart';
import 'package:rick_morty_app/data/web_services/user_local_dataSource.dart';
import 'package:rick_morty_app/helper/const.dart';
import 'package:rick_morty_app/presentation/screens/all_character_screens.dart';
import 'package:rick_morty_app/presentation/screens/character_details.dart';
import 'package:rick_morty_app/presentation/screens/splash_screen.dart';
import 'package:rick_morty_app/presentation/screens/try_hive&&sound.dart';

class RouteHelper {
  late CharactersCubit charactersCubit;
  late CharactersRepository charactersRepository;
  RouteHelper() {
    charactersRepository = CharactersRepository(Api());
    charactersCubit = CharactersCubit(charactersRepository);
  }

  Route? generateRoute(RouteSettings setting) {
    switch (setting.name) {
      case splashScreen:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case allCharactersScreens:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => charactersCubit,
            child: AllCharacterScreens(),
          ),
        );

      case detaliesCharacterScreens:
        final character = setting.arguments as CharacterModel;
        return MaterialPageRoute(
          builder: (_) => CharacterDetails(character: character),
        );

      case tryHiveSound:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                UserCubit(UserRepository(UserLocalDataSource())),
            child: TryHiveSound(),
          ),
        );

      default:
        return null;
    }
  }
}
