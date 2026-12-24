import 'package:flutter/material.dart';
import 'food.dart';

class DetailScreen extends StatelessWidget {
  final Food food;

  const DetailScreen({
    super.key,
    required this.food,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F3),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: const Color(0xFFFF7043),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                food.image,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.restaurant, size: 80),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Colors.orange),
                      Text(
                        ' ${food.rating}  •  ${food.category}',
                        style: const TextStyle(fontSize: 15),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'Rp${food.price}',
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF7043),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Deskripsi Makanan',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    food.description,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Komposisi Bahan',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: food.ingredients.map((ingredient) {
                      return Chip(
                        label: Text(ingredient),
                        backgroundColor: Colors.white,
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Informasi Tambahan',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  ListTile(
                    leading: const Icon(
                      Icons.local_fire_department,
                      color: Colors.deepOrange,
                    ),
                    title: const Text('Tingkat Kepedasan'),
                    trailing: Text(food.spicyLevel),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}