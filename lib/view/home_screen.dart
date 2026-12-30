import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[800],
        title: Text(
          "FreshBite",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          Icon(Icons.notifications_outlined, size: 35, color: Colors.white),
          SizedBox(width: 15),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageSlideshow(
              isLoop: true,
              autoPlayInterval: 3000,
              children: [
                Image.network(
                  'https://i.pinimg.com/1200x/05/0d/11/050d118f5f1ad4e8c0a1f2cbc12ba883.jpg',
                  fit: BoxFit.cover,
                ),
                Image.network(
                  "https://i.pinimg.com/1200x/05/0d/11/050d118f5f1ad4e8c0a1f2cbc12ba883.jpg",
                  fit: BoxFit.cover,
                ),
                Image.network(
                  'https://i.pinimg.com/1200x/bc/aa/65/bcaa65338e7e58d2376f01ec676f6705.jpg',
                  fit: BoxFit.cover,
                ),
              ],
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "Search Food",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Categories',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
