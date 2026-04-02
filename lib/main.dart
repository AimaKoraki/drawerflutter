import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // title of the app
  static const appTitle = 'News Reader App';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: appTitle),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // List of news articles
  int _selectedIndex = 0;

  static final List<Widget> _newsPages = <Widget>[
    // General news page
    _buildNewsPage(
      'Global Summit on Climate Change',
      'https://picsum.photos/id/10/800/400',
      'Leaders from around the world gather to discuss urgent climate actions and carbon emission targets for the next decade.',
    ),
    // Technology news page
    _buildNewsPage(
      'The Future of Artificial Intelligence',
      'https://picsum.photos/id/0/800/400',
      'New breakthroughs in neural networks are pushing the boundaries of what AI can achieve in healthcare and robotics.',
    ),
    // Sports news page
    _buildNewsPage(
      'Championship Finals Highlights',
      'https://picsum.photos/id/73/800/400',
      'A thrilling final match saw the underdogs take home the trophy in a stunning last-minute victory that surprised fans.',
    ),
    // Health news page
    _buildNewsPage(
      'Breakthrough in Medical Research',
      'https://picsum.photos/id/20/800/400',
      'Scientists have discovered a new treatment method that could significantly improve recovery times for chronic respiratory illnesses.',
    ),
  ];

  // Helper function to build a news page
  static Widget _buildNewsPage(String title, String imageUrl, String description) {
    // Placeholder for news page content
    return SingleChildScrollView(
      child: Padding(
        // Padding around the content
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and image
            Text(
              title,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // this is the image styling
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 450,
                width: double.infinity, // Make the image fill the available width
                fit: BoxFit.cover, // Fit the image to the container
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 250,
                  color: Colors.grey[300], // Placeholder color
                  child: const Icon(Icons.broken_image, size: 50), // Display an error icon
                ),
              ),
            ),
            // Description
            const SizedBox(height: 20),
            Text(
              description,
              style: const TextStyle(fontSize: 18, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const Text(
              'Published: October 26, 2023',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // Function to handle navigation
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Main build method
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary, // Set the background color to the primary color
      ),
      body: _newsPages[_selectedIndex],
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.newspaper, color: Colors.white, size: 48),
                  SizedBox(height: 10),
                  Text(
                    'News Categories',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.public),
              title: const Text('General'),
              selected: _selectedIndex == 0,
              onTap: () {
                _onItemTapped(0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.computer),
              title: const Text('Technology'),
              selected: _selectedIndex == 1,
              onTap: () {
                _onItemTapped(1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.sports_soccer),
              title: const Text('Sports'),
              selected: _selectedIndex == 2,
              onTap: () {
                _onItemTapped(2);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.health_and_safety),
              title: const Text('Health'),
              selected: _selectedIndex == 3,
              onTap: () {
                _onItemTapped(3);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
