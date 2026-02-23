import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'reels_screen.dart';
import 'notifications_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;

  const HomeScreen({super.key, required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Screens for bottom navigation
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    // This part now works correctly because widget.userName comes from the constructor.
    _screens = [
      FeedScreen(userName: widget.userName),
      ReelsScreen(),
      NotificationsScreen(),
      ProfileScreen(userName: widget.userName),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        // It's good practice to make the type 'fixed' when you have more than 3 items
        // to prevent the background from turning white.
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Feed'),
          BottomNavigationBarItem(icon: Icon(Icons.video_library), label: 'Reels'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// Feed Screen (same as before)
class FeedScreen extends StatelessWidget {
  final String userName;
  const FeedScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // FIX: Removed 'widget.' because it's not needed in a StatelessWidget.
        title: Text('Welcome, $userName'),
        backgroundColor: Colors.pink,
      ),
      body: ListView(
        children: const [
          PostCard(
            userName: "Alice Smith",
            userImage: "https://i.pravatar.cc/150?img=1",
            postText: "Had a great day at the park! 🌸",
            postImage: "https://picsum.photos/seed/picsum/600/400",
          ),
          PostCard(
            userName: "John Doe",
            userImage: "https://i.pravatar.cc/150?img=2",
            postText: "Check out my new artwork!",
            postImage: "https://picsum.photos/seed/art/600/400",
          ),
        ],
      ),
    );
  }
}

// Post Card Widget
class PostCard extends StatelessWidget {
  final String userName;
  final String userImage;
  final String postText;
  final String postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.userImage,
    required this.postText,
    required this.postImage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(backgroundImage: NetworkImage(userImage)),
            title: Text(userName),
            subtitle: const Text("2 hrs ago"),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(padding: const EdgeInsets.all(10), child: Text(postText)),
          Image.network(postImage),
          const Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Icon(Icons.favorite_border, color: Colors.pink),
                SizedBox(width: 10),
                Icon(Icons.comment, color: Colors.grey),
                SizedBox(width: 10),
                Icon(Icons.share, color: Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
