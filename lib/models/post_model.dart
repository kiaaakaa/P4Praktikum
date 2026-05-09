
class Post {
  final String id;    
  final int userId;
  final String title;
  final String body;
 
  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });
 
  
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'].toString(),
      userId: int.tryParse(json['userId'].toString()) ?? 0,
      title: json['title'] ?? 'Tanpa Judul',
      body: json['body'] ?? '',
    );
  }
}