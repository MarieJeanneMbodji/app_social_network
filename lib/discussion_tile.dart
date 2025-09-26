import 'package:flutter/material.dart';
import 'user_circle_avatar.dart';

class DiscussionTile extends StatelessWidget {
  final String? title;
  final String? numberOfNewMessages;
  final String? timeLastUpdate;
  final String? message;
  final String photoProfileUrl;
  const DiscussionTile({
    super.key,
    this.title,
    this.numberOfNewMessages,
    this.timeLastUpdate,
    this.message,
    required this.photoProfileUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      child: ListTile(
        leading: UserCircleAvatar(profilePhotoUrl: photoProfileUrl),
        title: Text(title ?? ""),
        subtitle: Text(message ?? ""),
        trailing: Container(
          width: 40,
          height: 80,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(timeLastUpdate ?? ""),
              SizedBox(height: 5),
              CircleAvatar(
                radius: 15,
                backgroundColor: Color(0XFF00ba9d),
                child: Text(
                  numberOfNewMessages ?? "",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
