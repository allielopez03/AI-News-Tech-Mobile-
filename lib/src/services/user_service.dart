import 'package:ai_news_feed/src/models/user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'users';

  Future<AppUser?> getUser(String uid) async {
    DocumentSnapshot doc =
        await _firestore.collection(_collection).doc(uid).get();
    if (doc.exists) {
      return AppUser(
        uid: doc.id,
        email: doc.get('email') ?? '',
        bookmarkedArticleIds:
            List<String>.from(doc.get('bookmarkedArticleIds') ?? []),
      );
    }
    return null;
  }

  Future<void> createUser(String uid, String email) async {
    await _firestore.collection(_collection).doc(uid).set({
      'email': email,
      'bookmarkedArticleIds': [],
    });
  }

  Future<void> toggleBookmark(String uid, String articleId) async {
    DocumentReference userDoc = _firestore.collection(_collection).doc(uid);
    AppUser? user = await getUser(uid);
    if (user != null) {
      if (user.bookmarkedArticleIds.contains(articleId)) {
        await userDoc.update({
          'bookmarkedArticleIds': FieldValue.arrayRemove([articleId])
        });
      } else {
        await userDoc.update({
          'bookmarkedArticleIds': FieldValue.arrayUnion([articleId])
        });
      }
    }
  }

  Future<List<String>> getBookmarkedArticleIds(String uid) async {
    AppUser? user = await getUser(uid);
    return user?.bookmarkedArticleIds ?? [];
  }
}
