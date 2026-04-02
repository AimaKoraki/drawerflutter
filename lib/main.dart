import 'package:flutter/material.dart';

// Entry point of the application
void main() => runApp(const MaterialApp(
      home: NewsApp(),
      debugShowCheckedModeBanner: false, // Removes the "debug" banner from the top right
    ));

// NewsApp is a StatefulWidget because the displayed content changes based on user interaction
class NewsApp extends StatefulWidget {
  const NewsApp({super.key});

  @override
  State<NewsApp> createState() => _NewsAppState();
}

class _NewsAppState extends State<NewsApp> {
  // _index keeps track of which news article is currently selected
  int _index = 0;

  // List of news articles, each represented as a Map with category, title, image URL, and description
  final List<Map<String, String>> _news = [
    {
      'cat': 'General',
      'title': 'Climate News',
      'img': 'https://picsum.photos/id/10/400/250',
      'desc': 'Global summits discuss new carbon targets.'
    },
    {
      'cat': 'Tech',
      'title': 'AI Advances',
      'img': 'https://picsum.photos/id/0/400/250',
      'desc': 'New AI models are changing software development.'
    },
    {
      'cat': 'Sports',
      'title': 'Final Scores',
      'img': 'https://picsum.photos/id/73/400/250',
      'desc': 'The underdogs won the championship last night.'
    },
    {
      'cat': 'Health',
      'title': 'Wellness Tips',
      'img': 'https://picsum.photos/id/20/400/250',
      'desc': 'Daily exercise significantly improves mental health.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Get the article data based on the current index
    final article = _news[_index];

    return Scaffold(
      appBar: AppBar(
        title: const Text('News Reader'),
        backgroundColor: Colors.blueAccent,
      ),
      // Drawer provides the side navigation menu
      drawer: Drawer(
        child: ListView(
          children: [
            // Header for the drawer menu
            const DrawerHeader(
              child: Center(
                child: Text('Categories', style: TextStyle(fontSize: 24)),
              ),
            ),
            // Dynamically generate navigation items for each news category
            for (int i = 0; i < _news.length; i++)
              ListTile(
                title: Text(_news[i]['cat']!),
                selected: _index == i, // Highlights the currently selected category
                onTap: () {
                  // Update the state with the new index and close the drawer
                  setState(() => _index = i);
                  Navigator.pop(context);
                },
              ),
          ],
        ),
      ),
      // Body displays the content of the selected news article
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Display News Title
            Text(
              article['title']!,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // Display News Image from the network
            Image.network(article['img']!),
            const SizedBox(height: 10),
            // Display News Description
            Text(
              article['desc']!,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
