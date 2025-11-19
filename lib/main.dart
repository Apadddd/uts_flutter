import 'package:flutter/material.dart';


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GalleryPage(),
    );
  }
}

class GalleryPage extends StatelessWidget {
  final List<String> images = [
    'https://picsum.photos/id/100/300/400',
    'https://picsum.photos/id/237/300/400',
    'https://picsum.photos/id/10/300/400',
    'https://picsum.photos/id/169/300/400',
    'https://picsum.photos/id/104/300/400',
    'https://picsum.photos/id/1084/300/400',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Galeri")),
      body: GridView.builder(
        padding: EdgeInsets.all(8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // jumlah kolom
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FullImagePage(url: images[index]),
                ),
              );
            },
            child: Image.network(images[index], fit: BoxFit.cover),
          );
        },
      ),
    );
  }
}

class FullImagePage extends StatelessWidget {
  final String url;
  FullImagePage({required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Image.network(url, fit: BoxFit.contain),
      ),
    );
  }
}