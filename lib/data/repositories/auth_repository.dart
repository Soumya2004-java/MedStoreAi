class AuthSession {
  const AuthSession({required this.accessToken, required this.roles});

  final String accessToken;
  final Set<String> roles;
}

class AuthRepository {
  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    return const AuthSession(accessToken: 'local-session', roles: {'USER'});
  }

  Future<AuthSession> register({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
    required String role,
  }) async {
    return AuthSession(
      accessToken: 'local-session',
      roles: {role.toUpperCase()},
    );
  }
}
