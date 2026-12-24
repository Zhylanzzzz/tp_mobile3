import 'package:flutter/material.dart';
import 'api_service.dart';
import 'article_model.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Berita',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const NewsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final ApiService apiService = ApiService();

  late Future<List<Article>> articlesFuture;

  final ScrollController _scrollController = ScrollController();

  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();

    articlesFuture = apiService.fetchArticles();

    _scrollController.addListener(() {
      if (_scrollController.offset > 300) {
        if (!_showBackToTop) {
          setState(() {
            _showBackToTop = true;
          });
        }
      } else {
        if (_showBackToTop) {
          setState(() {
            _showBackToTop = false;
          });
        }
      }
    });
  }

  Future<void> _refreshArticles() async {
    final newFuture = apiService.fetchArticles();

    setState(() {
      articlesFuture = newFuture;
    });

    try {
      await newFuture;
    } catch (_) {
    }
  }

  // Fungsi kembali ke atas
  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Berita Terkini (Indonesia)'),
      ),

      body: RefreshIndicator(
        onRefresh: _refreshArticles,

        child: FutureBuilder<List<Article>>(
          future: articlesFuture,

          builder: (context, snapshot) {

            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(
                    height: 300,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                ],
              );

            } else if (snapshot.hasError) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: 300,
                    child: Center(
                      child: Text(
                        'Error: ${snapshot.error}',
                      ),
                    ),
                  ),
                ],
              );

            } else if (snapshot.hasData &&
                snapshot.data!.isNotEmpty) {

              final articles = snapshot.data!;

              return ListView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: articles.length,

                itemBuilder: (context, index) {
                  final article = articles[index];

                  return Card(
                    margin: const EdgeInsets.all(10),
                    elevation: 4,

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          if (article.urlToImage != null)
                            Image.network(
                              article.urlToImage!,
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover,

                              errorBuilder:
                                  (context, error, stackTrace) {
                                return const Icon(
                                  Icons.image_not_supported,
                                  size: 50,
                                );
                              },
                            ),

                          const SizedBox(height: 10),

                          Text(
                            article.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            article.description ??
                                'Tidak ada deskripsi.',
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );

            } else {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(
                    height: 300,
                    child: Center(
                      child: Text(
                        'Tidak ada berita yang ditemukan.',
                      ),
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),

      // Tombol kembali ke atas
      floatingActionButton: _showBackToTop
          ? FloatingActionButton(
              onPressed: _scrollToTop,
              tooltip: 'Kembali ke atas',
              child: const Icon(Icons.arrow_upward),
            )
          : null,
    );
  }
}