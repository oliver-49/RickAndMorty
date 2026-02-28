import 'package:flutter/material.dart';
import 'package:rick_morty_app/data/models/character_model.dart';
import 'package:rick_morty_app/helper/app_color.dart';
import 'package:rick_morty_app/presentation/widgets/detalies_character.dart';

class CharacterDetails extends StatelessWidget {
  final CharacterModel character;
  const CharacterDetails({super.key, required this.character});

  Widget sliverAppBar() {
    return SliverAppBar(
      expandedHeight: 500,
      pinned: true,
      stretch: true,
      backgroundColor: AppColor.myGrey,
      iconTheme: IconThemeData(color: AppColor.myWhitew),
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: Text(
          character.name,
          style: TextStyle(color: AppColor.myWhitew),
          textAlign: TextAlign.center,
        ),
        background: Hero(
          tag: character.id,
          child: Image.network(
            character.image,
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.2),
            colorBlendMode: BlendMode.darken,
          ),
        ),
      ),
    );
  }

  Widget customDivider(double diverderLenght) {
    return Divider(
      color: AppColor.myyellow,
      height: 30,
      endIndent: diverderLenght,
      thickness: 2,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.myGrey,
      body: CustomScrollView(
        slivers: [
          sliverAppBar(),
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                margin: EdgeInsets.all(14),
                padding: EdgeInsets.all(14),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DetaliesCharacter(
                      title: 'try ',
                      vale: 'try any thing to see the function',
                    ),
                    customDivider(270),
                    DetaliesCharacter(title: 'Status ', vale: character.status),
                    customDivider(240),
                    DetaliesCharacter(
                      title: 'Species ',
                      vale: character.species,
                    ),
                    customDivider(230),
                    DetaliesCharacter(
                      title: 'Created At ',
                      vale: '2017 - 12 - 09',
                      // character.created,
                    ),
                    customDivider(210),
                  ],
                ),
              ),
              SizedBox(height: 500),
            ]),
          ),
        ],
      ),
    );
  }
}
