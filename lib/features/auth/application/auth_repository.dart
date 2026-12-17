abstract class AuthRepository {
  Future<void> signIn(String email, String password);

  Future<void> signUp({
    required String fullname,
    required String email,
    required String password,
  });

  Future<void> logOut();

  bool isLoggedIn();
}
