import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:rick_morty_app/data/models/character_model.dart';
import 'package:rick_morty_app/data/repo/characters_repository%20.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final CharactersRepository charactersRepository;

  CharactersCubit(this.charactersRepository) : super(CharactersInitial());

  void getAllcharacters() async {
    try {
      emit(CharactersLoading());

      final response = await charactersRepository.getAllCharacter();

      emit(
        CharactersLoaded(
          allCharacters: response.results,
          filteredCharacters: response.results,
          isSearching: false,
        ),
      );
    } catch (e) {
      emit(CharactersError(e.toString()));
    }
  }

  void searchCharacters(String query) {
//     if (query.isEmpty) {
//   stopSearching();
//   return;
// }

    if (state is CharactersLoaded) {
      final currentState = state as CharactersLoaded;
      final List<CharacterModel> filteredList = currentState.allCharacters
          .where(
            (element) =>
                element.name.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
          emit(
            CharactersLoaded(
                allCharacters: currentState.allCharacters,
                filteredCharacters: filteredList, 
                isSearching: true
            ));
    } 
  }
  void startSearching(){

    if (state is CharactersLoaded) {
      final currentState = state as CharactersLoaded;
      emit(
            CharactersLoaded(
                allCharacters: currentState.allCharacters,
                filteredCharacters: currentState.allCharacters, 
                isSearching: true
            ));
    }
  }

  void stopSearching() {
    if (state is CharactersLoaded) {
      final currentState = state as CharactersLoaded;
          emit(
            CharactersLoaded(
                allCharacters: currentState.allCharacters,
                filteredCharacters:  currentState.allCharacters, 
                isSearching: false
            ));
    } 
  }


}
