import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:rick_morty_app/data/repo/user_repo.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepository userRepository;

  UserCubit(this.userRepository) : super(UserInitial());

  Future<void> fetchName() async {
    emit(UserLoading());
    final name = await userRepository.getUserName();
    emit(UserLoaded(name));
  }

  Future<void> updateName(String newName) async {
    emit(UserLoading());
    await userRepository.cacheUserName(newName);
    emit(UserLoaded(newName));
  }
}
