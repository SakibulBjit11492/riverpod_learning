// সব URL এক জায়গায়
class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Users
  static const String users = '/users';
  static String userById(int id) => '/users/$id';

  // Posts
  static const String posts = '/posts';
  static String postById(int id) => '/posts/$id';
}
