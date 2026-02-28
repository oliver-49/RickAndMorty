part of 'characters_cubit.dart';

@immutable
sealed class CharactersState {}

final class CharactersInitial extends CharactersState {}

final class CharactersLoading extends CharactersState {}

final class CharactersError extends CharactersState {
  final String Error;
  CharactersError(this.Error);
}

final class CharactersLoaded extends CharactersState {

final List<CharacterModel> allCharacters ;
  final List<CharacterModel> filteredCharacters;
  final bool isSearching;

  CharactersLoaded({
    required this.allCharacters,
    required this.filteredCharacters,
    required this.isSearching,
  });

}

