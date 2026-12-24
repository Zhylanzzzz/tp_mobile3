import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// DATA WISATA
final List<Map<String, dynamic>> dataWisata = [
  {
    'nama': 'Kawah Putih',
    'lokasi': 'Ciwidey, Bandung',
    'gambar':
        'https://images.unsplash.com/photo-1470770841072-f978cf4d019e',
    'deskripsi':
        'Kawah Putih merupakan destinasi wisata alam yang terkenal dengan danau kawah berwarna putih kehijauan. Pemandangannya sangat indah dan cocok untuk berfoto.',
  },
  {
    'nama': 'Gunung Bromo',
    'lokasi': 'Probolinggo, Jawa Timur',
    'gambar':
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee',
    'deskripsi':
        'Gunung Bromo merupakan salah satu destinasi wisata populer di Indonesia yang terkenal dengan pemandangan matahari terbit dan lautan pasir.',
  },
  {
    'nama': 'Raja Ampat',
    'lokasi': 'Papua Barat Daya',
    'gambar':
        'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57',
    'deskripsi':
        'Raja Ampat terkenal dengan keindahan laut, pulau-pulau karst, dan keanekaragaman hayati bawah laut yang luar biasa.',
  },
  {
    'nama': 'Pantai Kuta',
    'lokasi': 'Bali',
    'gambar':
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
    'deskripsi':
        'Pantai Kuta merupakan destinasi wisata terkenal di Bali yang memiliki pasir putih dan pemandangan matahari terbenam.',
  },
  {
    'nama': 'Danau Toba',
    'lokasi': 'Sumatera Utara',
    'gambar':
        'https://images.unsplash.com/photo-1470770841072-f978cf4d019e',
    'deskripsi':
        'Danau Toba merupakan danau vulkanik terbesar di Indonesia dengan panorama alam yang indah dan udara yang sejuk.',
  },
  {
    'nama': 'Candi Borobudur',
    'lokasi': 'Magelang, Jawa Tengah',
    'gambar':
        'https://images.unsplash.com/photo-1537996194471-e657df975ab4',
    'deskripsi':
        'Candi Borobudur merupakan warisan budaya dunia yang memiliki nilai sejarah dan arsitektur yang sangat menarik.',
  },
];

// APLIKASI UTAMA
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Explore Wisata',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

// HALAMAN HOME
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Explore Wisata'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.blue,
          elevation: 0,
          leading: const Icon(Icons.explore),
          bottom: const TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(
                icon: Icon(Icons.grid_view),
                text: 'Grid View',
              ),
              Tab(
                icon: Icon(Icons.list),
                text: 'List View',
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            TampilanGridView(),
            TampilanListView(),
          ],
        ),
      ),
    );
  }
}

// NAVIGASI KE DETAIL
void bukaDetail(
  BuildContext context,
  Map<String, dynamic> item,
) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetailWisata(item: item),
    ),
  );
}

// TAMPILAN GRID VIEW
class TampilanGridView extends StatelessWidget {
  const TampilanGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      padding: const EdgeInsets.all(20),
      itemCount: dataWisata.length,
      itemBuilder: (context, index) {
        final item = dataWisata[index];

        return GestureDetector(
          onTap: () => bukaDetail(context, item),
          child: Card(
            elevation: 2,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  item['gambar'],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.broken_image);
                  },
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black87,
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item['nama'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item['lokasi'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// TAMPILAN LIST VIEW
class TampilanListView extends StatelessWidget {
  const TampilanListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: dataWisata.length,
      itemBuilder: (context, index) {
        final item = dataWisata[index];

        return GestureDetector(
          onTap: () => bukaDetail(context, item),
          child: Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                Image.network(
                  item['gambar'],
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 220,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.broken_image),
                    );
                  },
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black87,
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item['nama'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item['lokasi'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// HALAMAN DETAIL WISATA
class DetailWisata extends StatelessWidget {
  final Map<String, dynamic> item;

  const DetailWisata({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Colors.blue,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(item['nama']),
              background: Image.network(
                item['gambar'],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.broken_image);
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['nama'],
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item['lokasi'],
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    'Tentang Wisata',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item['deskripsi'],
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali'),
                    ),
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