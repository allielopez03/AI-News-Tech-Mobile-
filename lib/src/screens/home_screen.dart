import 'package:flutter/material.dart';
import 'package:ai_news_feed/src/services/news_service.dart';
import 'package:ai_news_feed/src/widgets/article_card.dart';
import 'package:ai_news_feed/src/models/article.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final NewsService _newsService = NewsService();
  final TextEditingController _searchController = TextEditingController();
  List<Article> _articles = [];
  List<Article> _filteredArticles = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchArticles();
    _searchController.addListener(_filterArticles);
  }

  Future<void> _fetchArticles() async {
    try {
      final articles = await _newsService.getArticles();
      setState(() {
        _articles = articles;
        _filteredArticles = articles;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      // Handle error
    }
  }

  void _filterArticles() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredArticles = _articles.where((article) {
        return article.title.toLowerCase().contains(query) ||
               article.content.toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> _generateAndAddArticle() async {
    String? prompt;
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Generate AI Article'),
          content: TextField(
            onChanged: (value) => prompt = value,
            decoration: const InputDecoration(
              hintText: "Enter a topic (e.g., 'Future of AI')",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (prompt != null && prompt!.isNotEmpty) {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Generating article...')),
                  );
                  try {
                    final generatedContent = await _newsService.generateAiArticle(prompt!);
                    final newArticle = Article(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: 'AI-Generated: $prompt',
                      content: generatedContent,
                      author: 'Gemini',
                      createdAt: DateTime.now(),
                      imageUrl: 'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/400/200',
                    );
                    await _newsService.addArticle(newArticle);
                    _fetchArticles();
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to generate article: $e')),
                    );
                  }
                }
              },
              child: const Text('Generate'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI News Feed'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search articles...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).scaffoldBackgroundColor,
              ),
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _fetchArticles,
              child: _filteredArticles.isEmpty
                  ? const Center(child: Text('No articles found.'))
                  : ListView.builder(
                      itemCount: _filteredArticles.length,
                      itemBuilder: (context, index) {
                        return ArticleCard(article: _filteredArticles[index]);
                      },
                    ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _generateAndAddArticle,
        label: const Text('Generate'),
        icon: const Icon(Icons.auto_awesome),
      ),
    );
  }
}
