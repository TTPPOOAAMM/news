import '../models/post.dart';

class ApiService {
  static Future<List<Post>> fetchPosts(int startIndex, int limit) async {
    await Future.delayed(const Duration(seconds: 1)); 
    return List.generate(
      limit,
      (index) => Post(
        id: startIndex + index,
        title: 'Заголовок №${startIndex + index}',
        body: 'Это текст новости для карточки под номером ${startIndex + index}.',
      ),
    );
  }
}