import 'dart:math';

import 'package:app_social_network/round_corner_pannel.dart';
import 'package:flutter/material.dart';
import 'user_circle_avatar.dart';
import 'discussion_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF333320),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0XFF333230),
        onPressed: () {},
        child: Icon(Icons.message, color: Colors.white),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            //zone entête
            buildHeading(),
            //Zone contacts favoris
            Positioned(
              top: 160,
              left: 0,
              right: 0,
              height: 250,
              child: RoundCornerPannel(
                child: buildFavoriteContactsPanel(context),
              ),
            ),

            //zone discution
            Positioned(
              top: 360,
              left: 0,
              right: 0,
              bottom: 0,
              child: RoundCornerPannel(
                color: Color(0XFFf4fffc),
                child: buildDiscussionPannel(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHeading() {
    TextStyle menuStyle = const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w300,
      fontSize: 22,
    );
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      height: 200,
      width: double.infinity,
      child: Column(
        children: [
          // ligne des icones
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.menu, color: Colors.white, size: 30),
              Icon(Icons.search, color: Colors.white, size: 30),
            ],
          ),
          const SizedBox(height: 30), //Espace vertical
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {},
                child: Text("Messages", style: menuStyle),
              ),
              TextButton(
                onPressed: () {},
                child: Text("En ligne", style: menuStyle),
              ),
              TextButton(
                onPressed: () {},
                child: Text("Groupes", style: menuStyle),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Row buildFavoriteLine() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Contacts Favoris",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w400,
            fontSize: 20,
          ),
        ),
        Icon(Icons.more_horiz, color: Colors.white, size: 22),
      ],
    );
  }

  // méthode qui construit le panneau des contacts favoris
  Widget buildFavoriteContactsPanel(BuildContext context) {
    return RoundCornerPannel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // titre
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Contacts favoris",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Icon(Icons.more_horiz, color: Colors.white),
            ],
          ),

          SizedBox(height: 15),

          // liste horizontale des avatars
          UserCircleAvatar(
            profilePhotoUrl: "",
          ).buildHorizontalListContacts(context),
        ],
      ),
    );
  }

  Widget buildDiscussionPannel() {
    return Container(
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 224, 250, 242),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: ListView.builder(
        itemCount: 20,
        itemBuilder: (context, index) {
          return DiscussionTile(
            title: "User $index",
            message: "Last message $index",

            photoProfileUrl:
                "https://randomuser.me/api/portraits/men/$index.jpg",
            numberOfNewMessages: "${Random().nextInt(99)}",
            timeLastUpdate:
                "${Random().nextInt(24).toString().padLeft(2, '0')}:"
                "${Random().nextInt(60).toString().padLeft(2, '0')}",
          );
        },
      ),
    );
  }
}
