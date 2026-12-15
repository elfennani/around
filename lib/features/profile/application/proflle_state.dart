sealed class ProfileState {}

class ProfileUnauthenticated extends ProfileState {}

class ProfileAuthenticated extends ProfileState {
  final String id;
  final String fullname;
  final String email;
  final String? avatar;

  new({
    required this.id,
    required this.fullname,
    required this.email,
    required this.avatar,
  });

  /// Note: Apparently `auth.users` is not accessible through the `select` api
  ///       so I need to provide it separately through `supabase.auth.currentUser`
  factory ProfileAuthenticated.fromJson(
    Map<String, dynamic> json,
    String email,
  ) {
    return ProfileAuthenticated(
      id: json["id"],
      fullname: json["fullname"],
      email: email,
      avatar: json["avatar_url"],
    );
  }
}
