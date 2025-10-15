import 'package:flutter/material.dart';

class SoopStoryScreen extends StatelessWidget {
  const SoopStoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.black,
        title: Text('Soop Story', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset('assets/bg_image.png'),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Football at Central Park',
                  style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                Text('Great Game!', style: TextStyle(fontSize: 24)),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: Colors.orange),
                    Icon(Icons.star, color: Colors.orange),
                    Icon(Icons.star, color: Colors.orange),
                    Icon(Icons.star, color: Colors.orange),
                    Icon(Icons.star_half, color: Colors.orange),
                  ],
                ),
                SizedBox(height: 16), // space from bottom
              ],
            ),
          ),
        ],
      ),
    );
  }
}
