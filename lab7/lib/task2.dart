import 'package:flutter/material.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  
  final List<String> imageUrls = const [
    'https://www.pinterest.com/pin/639511215875584266/',
    'https://www.pinterest.com/pin/158540849377142123/',
    'https://www.pinterest.com/pin/416442296822012565/',
    'https://www.pinterest.com/pin/10907224092781196/',
    'https://www.pinterest.com/pin/3096293489961243/',
    'https://www.pinterest.com/pin/4292562140092508/',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 2: Image Gallery'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const SizedBox(height: 50),
        
          const Text(
            'My Photo Gallery',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF003366),
            ),
          ),
          const SizedBox(height: 40),
       
          SizedBox(
            height: 150, 
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: imageUrls.length,
              itemBuilder: (context, index) {
                return _buildImageItem(imageUrls[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

 
  Widget _buildImageItem(String imageUrl) {
    return Padding(
      padding: const EdgeInsets.all(8.0), 
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.0), 
        child: Image.network(
          imageUrl,
          width: 120,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: 120,
              color: Colors.grey[200],
              alignment: Alignment.center,
              child: const Icon(Icons.error, color: Colors.yellow),
            );
          },
        ),
      ),
    );
  }
}