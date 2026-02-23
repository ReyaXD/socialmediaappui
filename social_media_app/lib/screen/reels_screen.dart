import 'package:flutter/material.dart';

class ReelsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reels"), backgroundColor: Colors.pink),
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              // Video Placeholder
              Container(
                color: Colors.grey[300],
                child: Center(child: Icon(Icons.play_circle_outline, size: 100, color: Colors.white70)),
              ),
              // Reels info
              Positioned(
                bottom: 20,
                left: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("User $index", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text("Cool reel description here", style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}