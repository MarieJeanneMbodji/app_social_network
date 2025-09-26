import 'package:flutter/material.dart';

class UserCircleAvatar extends StatelessWidget {
  final profilePhotoUrl;
  final double outterRadius;
  final double innerRadius;
  const UserCircleAvatar({
    super.key,
    required this.profilePhotoUrl,
    this.outterRadius = 35,
    this.innerRadius = 30,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      radius: outterRadius,
      child: CircleAvatar(
        backgroundColor: Colors.black,
        backgroundImage: NetworkImage(profilePhotoUrl),
        radius: innerRadius,
      ),
    );
  }

  // la méthode buildHorizontalListContacts affiche la liste des
  //membres favoris en utilisant la classe UserCicleAvatar qu’on vient de créer
  Widget buildHorizontalListContacts(BuildContext context) {
    return Container(
      height: 130,
      width: MediaQuery.of(context).size.width,
      child: ListView.builder(
        padding: EdgeInsets.only(left: 20, right: 0, top: 5, bottom: 5),
        physics: const AlwaysScrollableScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UserCircleAvatar(
                  profilePhotoUrl:
                      "https://randomuser.me/api/portraits/men/$index.jpg",
                  outterRadius: 36,
                  innerRadius: 33,
                ),
                Text(
                  "UserName $index",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
