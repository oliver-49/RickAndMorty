import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rick_morty_app/business_logic/user/user_cubit.dart';

class TryHiveSound extends StatefulWidget {
  const TryHiveSound({super.key});

  @override
  State<TryHiveSound> createState() => _TryHiveSoundState();
}

class _TryHiveSoundState extends State<TryHiveSound> {
  @override
  void initState() {
    super.initState();
    //call the fetchName method to get the name from Hive when the widget is initialized
    context.read<UserCubit>().fetchName();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            BlocBuilder<UserCubit, UserState>(
              builder: (context, state) {
                if (state is UserLoading) {
                  return CircularProgressIndicator();
                }
                if (state is UserLoaded) {
                  return state.name == ''
                      ? Text("اكتب اسمك تحت")
                      : Text("أهلاً يا ${state.name}");
                }
                return Center(child: Text("اكتب اسمك تحت"));
              },
            ),

            TextField(
              onSubmitted: (text) {
                context.read<UserCubit>().updateName(text);
              },
            ),
          ],
        ),
      ),
    );
  }
}
