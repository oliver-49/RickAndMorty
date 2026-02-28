import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty_app/business_logic/cubit/characters_cubit.dart';
import 'package:rick_morty_app/helper/app_color.dart';
import 'package:rick_morty_app/presentation/widgets/carachter_card.dart';

class AllCharacterScreens extends StatefulWidget {
  const AllCharacterScreens({super.key});

  @override
  State<AllCharacterScreens> createState() => _AllCharacterScreensState();
}

class _AllCharacterScreensState extends State<AllCharacterScreens> {
  TextEditingController textFieldController = TextEditingController();

  @override
  void initState() {
    super.initState();
    BlocProvider.of<CharactersCubit>(context).getAllcharacters();
  }

  Widget buildLoadedscreen(CharactersLoaded state) {
    //   return SingleChildScrollView(
    //     child: Container(
    //       color: Colors.red,
    //       child: Column(children: [charactersFrame( state)]),
    //     ),
    //   );
    // }

    // Widget charactersFrame(CharactersLoaded state) {
    return state.filteredCharacters.isEmpty
        // textFieldController.text.isNotEmpty
        ? Container(
            height: 200,
            child: Center(
              child: Text(
                "there is no chracter ",
                style: TextStyle(color: AppColor.myWhitew, fontSize: 20),
              ),
            ),
          )
        : GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 2 / 3,
              crossAxisSpacing: 1,
              mainAxisSpacing: 1,
            ),
            itemCount: state.filteredCharacters.length,
            // filterCharacterList.isEmpty
            //     ? allCharacters.length
            //     : filterCharacterList.length,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: AlwaysScrollableScrollPhysics(),
            itemBuilder: (ctx, index) {
              return CarachterCard(
                state.filteredCharacters[index],
                // filterCharacterList.isEmpty
                //     ? allCharacters[index]
                //     : filterCharacterList[index],
              );
            },
          );
  }

  Widget searchBar() {
    return TextField(
      controller: textFieldController,
      cursorColor: AppColor.myGrey,
      decoration: InputDecoration(
        hintText: 'Find a character ...',
        border: InputBorder.none,
        hintStyle: TextStyle(color: AppColor.myGrey, fontSize: 18),
      ),
      style: TextStyle(color: AppColor.myGrey, fontSize: 18),
      onChanged: (character) {
        // filteredFunctionList(character);
        context.read<CharactersCubit>().searchCharacters(character);
      },
    );
  }

  Widget searchIcon() {
    return IconButton(
      color: AppColor.myGrey,
      onPressed: () => startSearching(),
      icon: Icon(Icons.search),
    );
  }

  void startSearching() {
    // send to cubit sign to start searching
    context.read<CharactersCubit>().startSearching();

    ModalRoute.of(context)!.addLocalHistoryEntry(
      LocalHistoryEntry(
        onRemove: () {
          // stopSearching();

          context.read<CharactersCubit>().stopSearching();

          textFieldController.clear();
        },
      ),
    );
  }

  void stopSearching() {
    context.read<CharactersCubit>().stopSearching();
  }

  Widget clearIcon() {
    return IconButton(
      color: AppColor.myGrey,
      onPressed: () {
        // stopSearching();
        Navigator.of(context).pop();
      },
      icon: Icon(Icons.clear),
    );
  }

  Widget buildBody(CharactersState state) {
    if (state is CharactersLoading) {
      return Center(child: CircularProgressIndicator(color: AppColor.myyellow));
    } else if (state is CharactersLoaded) {
      // allCharacters = state.allCharacters;
      return buildLoadedscreen(state);
    }
    return Container(color: AppColor.myGrey, height: 200);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            leading: (state is CharactersLoaded && state.isSearching)
                ? BackButton(
                    color: AppColor.myGrey,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  )
                : null,

            //  leading: searching ? BackButton(color: AppColor.myGrey) : null,
            title: (state is CharactersLoaded && state.isSearching)
                ? searchBar()
                : titleAppbar(),
            // title: searching ? searchBar() : titleAppbar(),
            actions: [
              (state is CharactersLoaded && state.isSearching)
                  ? clearIcon()
                  : searchIcon(),
            ],
            // actions: [searching ? clearIcon() : searchIcon()],
            backgroundColor: AppColor.myyellow,
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              context.read<CharactersCubit>().getAllcharacters();
              if (state is CharactersLoaded && state.isSearching) {
                Navigator.pop(context);
                textFieldController.clear();
              }
            },
            color: AppColor.myyellow,
            backgroundColor: Colors.black,
            child: Container(color: AppColor.myGrey, child: buildBody(state)),
          ),
        );
      },
    );
  }
}

class titleAppbar extends StatelessWidget {
  const titleAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Characters",
      style: TextStyle(
        color: AppColor.myGrey,
        fontSize: 23,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
