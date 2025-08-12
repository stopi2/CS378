import 'package:flutter/material.dart';

void main() => runApp(MyApp());

// Main app widget that initializes the MaterialApp
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ExploreChicagoApp(), // Sets the home widget as ExploreChicagoApp
    );
  }
}

// Stateful widget to manage state for the Explore Chicago app
class ExploreChicagoApp extends StatefulWidget {
  @override
  _ExploreChicagoAppState createState() => _ExploreChicagoAppState();
}

// State class for ExploreChicagoApp
class _ExploreChicagoAppState extends State<ExploreChicagoApp> with SingleTickerProviderStateMixin {
  late TabController _tabController; // TabController to handle tab changes

  // Lists to track likes and dislikes for museums and sports teams
  List<int> museumLikes = List.filled(5, 0); // Initialize with 5 zeroes
  List<int> museumDislikes = List.filled(5, 0); // Initialize with 5 zeroes
  List<int> sportsLikes = List.filled(5, 0); // Initialize with 5 zeroes
  List<int> sportsDislikes = List.filled(5, 0); // Initialize with 5 zeroes

  @override
  void initState() {
    super.initState();
    // Initialize the TabController with 2 tabs and sync it with the widget's state
    _tabController = TabController(length: 2, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    // Clean up the TabController when the widget is removed from the tree
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true, // App bar remains pinned at the top when scrolling
            floating: false,
            snap: false,
            centerTitle: true, // Centers the title text
            title: Text(
              'Explore Chicago', // Title of the app
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 28.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 6.0,
                    color: Colors.black.withOpacity(0.7),
                    offset: Offset(2.0, 2.0),
                  ),
                ],
              ),
            ),
            expandedHeight: 230.0, // Expands the app bar to this height
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                // Background image for the app bar
                'https://images.unsplash.com/photo-1547838555-1a3b10c67181?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Y2hpY2FnbyUyMHNreWxpbmV8ZW58MHx8MHx8fDA%3D',
                fit: BoxFit.cover,
              ),
              collapseMode: CollapseMode.parallax, // Adds a parallax effect on scroll
            ),
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(60.0),
              child: Container(
                color: Colors.black.withOpacity(0.5), // Adds a semi-transparent black background to the tab bar
                child: TabBar(
                  controller: _tabController, // Links the TabBar to the TabController
                  labelColor: Colors.white, // Color of the selected tab label
                  unselectedLabelColor: Colors.white70, // Color of the unselected tab labels
                  indicatorColor: Colors.white, // Color of the tab indicator
                  indicatorWeight: 3.0, // Thickness of the indicator
                  tabs: [
                    // Define the tabs for Museums and Sports Teams
                    Tab(icon: Icon(Icons.museum, size: 24), text: "Museums"),
                    Tab(icon: Icon(Icons.sports, size: 24), text: "Sports Teams"),
                  ],
                ),
              ),
            ),
          ),
          SliverFillRemaining(
            // This fills the remaining space with the TabBarView content
            child: TabBarView(
              controller: _tabController, // Links the TabBarView to the TabController
              children: [
                // Define the content for each tab
                MuseumsTab(
                  likes: museumLikes,
                  dislikes: museumDislikes,
                  onLikePressed: updateMuseumLikes,
                  onDislikePressed: updateMuseumDislikes,
                ),
                SportsTeamsTab(
                  likes: sportsLikes,
                  dislikes: sportsDislikes,
                  onLikePressed: updateSportsLikes,
                  onDislikePressed: updateSportsDislikes,
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        // Floating action button displays a message about the current tab
        onPressed: () {
          String tabName = (_tabController.index == 0) ? 'Museums' : 'Sports Teams'; // Determines which tab is active
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('You are viewing $tabName'))); // Displays a snackbar message
        },
        child: Icon(Icons.info), // Icon for the floating action button
      ),
    );
  }

  // Update functions to increase the likes/dislikes count for museums
  void updateMuseumLikes(int index) {
    setState(() {
      museumLikes[index]++;
    });
  }

  void updateMuseumDislikes(int index) {
    setState(() {
      museumDislikes[index]++;
    });
  }

  // Update functions to increase the likes/dislikes count for sports teams
  void updateSportsLikes(int index) {
    setState(() {
      sportsLikes[index]++;
    });
  }

  void updateSportsDislikes(int index) {
    setState(() {
      sportsDislikes[index]++;
    });
  }
}

// Widget for the Museums Tab, showing a list of museums with likes and dislikes
class MuseumsTab extends StatelessWidget {
  final List<int> likes;
  final List<int> dislikes;
  final void Function(int) onLikePressed;
  final void Function(int) onDislikePressed;

  MuseumsTab({required this.likes, required this.dislikes, required this.onLikePressed, required this.onDislikePressed});

  // List of museums to display
  final List<Map<String, String>> museums = [
    {
      'name': 'Art Institute of Chicago',
      'address': '111 S Michigan Ave, Chicago, IL 60603',
      'image': 'https://images.squarespace-cdn.com/content/v1/60ac6f2aa1405c7d7712d66e/a8d6825a-a2ae-4451-9737-864f71221f0b/AICWU_museum.png'
    },
    {
      'name': 'Museum of Science & Industry',
      'address': '5700 S Lake Shore Dr, Chicago, IL 60637',
      'image': 'https://cdn.theorg.com/0aef9130-1392-4b2f-b22f-8258a8d9148b_thumb.jpg'
    },
    {
      'name': 'Field Museum',
      'address': '1400 S Lake Shore Dr, Chicago, IL 60605',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQGdMBmoY2vJez8ABqZE1N06Oo81Y5AcoWd5w&s'
    },
    {
      'name': 'Adler Planetarium',
      'address': '1300 S Lake Shore Dr, Chicago, IL 60605',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3MKiIaOPM3_Ix6U8t39u2pPTWuKjWDbLH9Q&s'
    },
    {
      'name': 'Shedd Aquarium',
      'address': '1200 S Lake Shore Dr, Chicago, IL 60605',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR0b5TH7hqatfE0v33KC0LVykgVLJhhbfCnhQ&s'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16.0),
      itemCount: museums.length, // Number of items in the list
      itemBuilder: (context, index) {
        return buildBox(museums[index], index); // Build a box for each museum
      },
    );
  }

  // Method to build each card (box) for a museum
  Widget buildBox(Map<String, String> museum, int index) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      elevation: 0.0, // No elevation, making it flat
      color: Colors.black.withOpacity(0.7), // Semi-transparent black background for the card
      margin: EdgeInsets.symmetric(vertical: 8.0), // Adds vertical margin between cards
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(museum['name']!, style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.white)), // Museum name
                Image.network(museum['image']!, height: 40, width: 35, fit: BoxFit.cover), // Museum image
              ],
            ),
            SizedBox(height: 10), // Adds spacing between elements
            Text(
              museum['address']!, // Museum address
              style: TextStyle(
                fontSize: 14.0,
                color: Colors.white70,
              ),
            ),
            SizedBox(height: 10), // Adds spacing between elements
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(Icons.thumb_up, color: Colors.green), // Like button
                  onPressed: () => onLikePressed(index), // Calls the onLikePressed callback when pressed
                ),
                Text(
                  likes[index].toString(), // Displays the current number of likes
                  style: TextStyle(fontSize: 14.0, color: Colors.white),
                ),
                SizedBox(width: 8), // Adds space between buttons
                IconButton(
                  icon: Icon(Icons.thumb_down, color: Colors.red), // Dislike button
                  onPressed: () => onDislikePressed(index), // Calls the onDislikePressed callback when pressed
                ),
                Text(
                  dislikes[index].toString(), // Displays the current number of dislikes
                  style: TextStyle(fontSize: 14.0, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Widget for the Sports Teams Tab, showing a list of sports teams with likes and dislikes
class SportsTeamsTab extends StatelessWidget {
  final List<int> likes;
  final List<int> dislikes;
  final void Function(int) onLikePressed;
  final void Function(int) onDislikePressed;

  SportsTeamsTab({required this.likes, required this.dislikes, required this.onLikePressed, required this.onDislikePressed});

  // List of sports teams to display
  final List<Map<String, String>> sportsTeams = [
    {
      'name': 'Chicago Bulls',
      'address': 'United Center, 1901 W Madison St, Chicago, IL 60612',
      'image': 'https://s.yimg.com/cv/apiv2/default/nba/20181212/500x500/bulls_wbgs.png'
    },
    {
      'name': 'Chicago Cubs',
      'address': 'Wrigley Field, 1060 W Addison St, Chicago, IL 60613',
      'image': 'https://seeklogo.com/images/C/chicago-cubs-logo-CE29653727-seeklogo.com.png'
    },
    {
      'name': 'Chicago White Sox',
      'address': 'Guaranteed Rate Field, 333 W 35th St, Chicago, IL 60616',
      'image': 'https://cdn.choosechicago.com/uploads/2024/04/Chicago-White-Sox1-1.png'
    },
    {
      'name': 'Chicago Bears',
      'address': 'Soldier Field, 1410 S Museum Campus Dr, Chicago, IL 60605',
      'image': 'https://a.espncdn.com/combiner/i?img=/i/teamlogos/nfl/500/chi.png'
    },
    {
      'name': 'Chicago Fire FC',
      'address': 'Soldier Field, 1410 S Museum Campus Dr, Chicago, IL 60605',
      'image': 'https://seeklogo.com/images/C/chicago-cubs-logo-CE29653727-seeklogo.com.png'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16.0),
      itemCount: sportsTeams.length, // Number of items in the list
      itemBuilder: (context, index) {
        return buildBox(sportsTeams[index], index); // Build a box for each sports team
      },
    );
  }

  // Method to build each card (box) for a sports team
  Widget buildBox(Map<String, String> team, int index) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      elevation: 0.0, // No elevation, making it flat
      color: Colors.black.withOpacity(0.7), // Semi-transparent black background for the card
      margin: EdgeInsets.symmetric(vertical: 8.0), // Adds vertical margin between cards
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(team['name']!, style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.white)), // Team name
                Image.network(team['image']!, height: 40, width: 35, fit: BoxFit.cover), // Team image
              ],
            ),
            SizedBox(height: 10), // Adds spacing between elements
            Text(
              team['address']!, // Team address
              style: TextStyle(
                fontSize: 14.0,
                color: Colors.white70,
              ),
            ),
            SizedBox(height: 10), // Adds spacing between elements
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(Icons.thumb_up, color: Colors.green), // Like button
                  onPressed: () => onLikePressed(index), // Calls the onLikePressed callback when pressed
                ),
                Text(
                  likes[index].toString(), // Displays the current number of likes
                  style: TextStyle(fontSize: 14.0, color: Colors.white),
                ),
                SizedBox(width: 8), // Adds space  between buttons
                IconButton(
                  icon: Icon(Icons.thumb_down, color: Colors.red), // Dislike button
                  onPressed: () => onDislikePressed(index), // Calls the onDislikePressed callback when pressed
                ),
                Text(
                  dislikes[index].toString(), // Displays the current number of dislikes
                  style: TextStyle(fontSize: 14.0, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
