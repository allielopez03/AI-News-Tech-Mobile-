import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ai_news_feed/src/models/article.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class NewsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Fetch all articles from Firestore
  Future<List<Article>> getArticles() async {
    QuerySnapshot snapshot = await _firestore.collection('articles').get();
    return snapshot.docs.map((doc) => Article.fromFirestore(doc)).toList();
  }

  // Add a new article to Firestore
  Future<void> addArticle(Article article) async {
    await _firestore.collection('articles').add(article.toJson());
  }

  // Generate an AI-written article using Gemini
  Future<String> generateAiArticle(String prompt) async {
    try {
      // Initialize the Gemini model
      final model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: 'YOUR_API_KEY_HERE', // Replace with your actual API key
      );

      // Generate content
      final response = await model.generateContent([
        Content.text(prompt),
      ]);

      // Return the generated text
      return response.text ?? 'No response from model.';
    } catch (e) {
      return 'Error generating text: $e';
    }
  }
}
