import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final String userName;

  ProfileScreen({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(userName), backgroundColor: Colors.pink),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage("https://via.placeholder.com/100"),
            ),
            SizedBox(height: 10),
            Text(userName, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("@rhealyn_toyado", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(children: [Text("120"), Text("Posts")]),
                Column(children: [Text("500"), Text("Followers")]),
                Column(children: [Text("300"), Text("Following")]),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
              child: Text("Edit Profile"),
            ),
            SizedBox(height: 20),
            // Sample Posts Grid
            Padding(
              padding: EdgeInsets.all(10),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 6,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                ),
                itemBuilder: (context, index) {
                  return Image.network("https://via.placeholder.com/100", fit: BoxFit.cover);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}