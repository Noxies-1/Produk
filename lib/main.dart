import 'dart:io';
import 'package:flutter/material.dart';
import 'package:tugas5/detail_page.dart';
import 'package:tugas5/product.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Navigation Flutter",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product(
        name: 'Laptop',
        description: 'Laptop gaming dengan processor Intel Core i7 generasi terbaru, RAM 16GB, dan SSD 512GB. Cocok untuk gaming dan produktivitas.',
        imageUrl: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800',
      ),
      Product(
        name: 'HP',
        description: 'Smartphone flagship dengan kamera 108MP, layar AMOLED 6.7 inci, baterai 5000mAh, dan fast charging 65W.',
        imageUrl: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=800',
      ),
      Product(
        name: 'TV',
        description: 'Smart TV 55 inci dengan resolusi 4K Ultra HD, teknologi HDR, dan sistem operasi Android TV untuk streaming.',
        imageUrl: 'https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?w=800',
      ),
      Product(
        name: 'Tablet',
        description: 'Tablet premium dengan layar 11 inci, stylus pen support, perfect untuk digital art dan note-taking. Processor powerful untuk multitasking.',
        imageUrl: 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=800',
      ),
    ];
    
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Produk"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                product.imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 60,
                    height: 60,
                    color: Colors.grey[300],
                    child: Icon(Icons.image, color: Colors.grey[600]),
                  );
                },
              ),
            ),
            title: Text(
              product.name,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              product.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => DetailPage(product: product)
                ),
              );
            },
          );
        },
      ),
    );
  }
}