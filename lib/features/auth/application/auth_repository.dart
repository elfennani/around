abstract class AuthRepository {
  Future<void> signIn(String email, String password);

  bool isLoggedIn();
}
