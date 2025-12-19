class AppUser {
  final String uid;
  final String email;
  final List<String> bookmarkedArticleIds;

  AppUser({
    required this.uid,
    required this.email,
    this.bookmarkedArticleIds = const [],
  });
}
