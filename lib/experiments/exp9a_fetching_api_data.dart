import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async'; // For Future

// 9.a) Fetch data from a REST API.

// A simple data model class for our Post
class Post {
  final int id;
  final String title;
  final String body;

  Post({required this.id, required this.title, required this.body});

  // Factory constructor to create a Post from JSON
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}

class Exp9aApiFetch extends StatefulWidget {
  const Exp9aApiFetch({super.key});

  @override
  State<Exp9aApiFetch> createState() => _Exp9aApiFetchState();
}

class _Exp9aApiFetchState extends State<Exp9aApiFetch> {
  // A Future to hold our network request
  late Future<Post> _futurePost;
  int _currentPostId = 1;

  @override
  void initState() {
    super.initState();
    _futurePost = fetchPost(_currentPostId);
  }

  // 9.a) The function that fetches data from the API
  Future<Post> fetchPost(int id) async {
    try {
      // Using a delay to make the loading spinner more obvious
      await Future.delayed(const Duration(milliseconds: 700));

      final response = await http
          .get(Uri.parse('https://jsonplaceholder.typicode.com/posts/$id'));

      if (response.statusCode == 200) {
        // If the server returns a 200 OK response, parse the JSON.
        return Post.fromJson(jsonDecode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // throw an exception.
        throw Exception(
            'Failed to load post (StatusCode: ${response.statusCode})');
      }
    } catch (e) {
      // Handle network errors or parsing errors
      throw Exception('Failed to fetch post: $e');
    }
  }

  void _fetchNextPost() {
    setState(() {
      _currentPostId++;
      _futurePost = fetchPost(_currentPostId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("9a. Fetching API Data"),
        backgroundColor: Colors.green.shade900,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          // 9.a) FutureBuilder is the best widget for handling async data
          child: FutureBuilder<Post>(
            future: _futurePost,
            builder: (context, snapshot) {
              // Case 1: Data is still loading
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text("Fetching data from API..."),
                  ],
                );
              }

              // Case 2: An error occurred
              if (snapshot.hasError) {
                return Column(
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
                      onPressed: () =>
                          setState(() => _futurePost = fetchPost(_currentPostId)),
                      icon: const Icon(Icons.refresh),
                      label: const Text("Try Again"),
                    )
                  ],
                );
              }

              // Case 3: Data has been successfully fetched
              if (snapshot.hasData) {
                final post = snapshot.data!;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Data Fetched Successfully!",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 20),
                    Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(post.id.toString()),
                        ),
                        title: Text(
                          post.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                        "See 9b for how to display this data in a full list."),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: _fetchNextPost,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text("Fetch Next Post"),
                    )
                  ],
                );
              }

              // Default case (shouldn't be reached)
              return const Text("No data.");
            },
          ),
        ),
      ),
    );
  }
}