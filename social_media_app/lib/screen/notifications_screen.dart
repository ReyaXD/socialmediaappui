import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notifications"), backgroundColor: Colors.pink),
      body: ListView(
        children: List.generate(5, (index) {
          return ListTile(
            leading: CircleAvatar(backgroundImage: NetworkImage("https://via.placeholder.com/50")),
            title: Text("User $index liked your post"),
            subtitle: Text("${index + 1} hrs ago"),
            trailing: Icon(Icons.favorite, color: Colors.pink),
          );
        }),
      ),
    );
  }
}