import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async'; // For Future

// 9.b) Display the fetched data in a meaningful way in the UI.

// Re-using the Post model from 9a
class Post {
  final int id;
  final String title;
  final String body;

  Post({required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}

class Exp9bApiDisplay extends StatefulWidget {
  const Exp9bApiDisplay({super.key});

  @override
  State<Exp9bApiDisplay> createState() => _Exp9bApiDisplayState();
}

class _Exp9bApiDisplayState extends State<Exp9bApiDisplay> {
  // This future now holds a LIST of posts
  late Future<List<Post>> _futurePosts;

  @override
  void initState() {
    super.initState();
    _futurePosts = fetchPosts();
  }

  // This function now fetches all posts
  Future<List<Post>> fetchPosts() async {
    try {
      final response = await http
          .get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));

      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);

        // Map the JSON list to a List<Post>
        return jsonList.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception(
            'Failed to load posts (StatusCode: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Failed to fetch posts: $e');
    }
  }

  void _retryFetch() {
    setState(() {
      // Trigger a new fetch by updating the Future
      _futurePosts = fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("9b. Displaying API Data"),
        backgroundColor: Colors.green.shade900,
      ),
      // 9.b) FutureBuilder is the best widget for handling async data
      body: FutureBuilder<List<Post>>(
        future: _futurePosts,
        builder: (context, snapshot) {
          // Case 1: Data is still loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text("Fetching data from API..."),
                ],
              ),
            );
          }

          // Case 2: An error occurred
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline,
                        color: Colors.red.shade300, size: 50),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: _retryFetch,
                      icon: const Icon(Icons.refresh),
                      label: const Text("Try Again"),
                    )
                  ],
                ),
              ),
            );
          }

          // Case 3: Data has been successfully fetched
          if (snapshot.hasData) {
            final posts = snapshot.data!;
            // 9.b) Displaying data in a meaningful way (a ListView)
            return ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                // Using an animated entry for a professional feel
                return AnimatedListItem(
                  index: index,
                  child: Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(post.id.toString()),
                      ),
                      title: Text(
                        post.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        post.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                );
              },
            );
          }

          // Default case (shouldn't be reached)
          return const Center(child: Text("No data."));
        },
      ),
    );
  }
}

// A simple wrapper to animate list items as they appear
class AnimatedListItem extends StatefulWidget {
  final int index;
  final Widget child;
  const AnimatedListItem({super.key, required this.index, required this.child});

  @override
  State<AnimatedListItem> createState() => _AnimatedListItemState();
}

class _AnimatedListItemState extends State<AnimatedListItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    // Stagger the animation based on the item's index
    final delay = Duration(milliseconds: (widget.index * 40).clamp(0, 500));

    _fadeAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slideAnimation = Tween(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(delay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.child,
      ),
    );
  }
}