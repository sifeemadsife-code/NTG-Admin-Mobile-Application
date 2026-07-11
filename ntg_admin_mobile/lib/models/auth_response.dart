class AuthResponse {
  final String token;
  final int expiresAt;
  final String role;

  AuthResponse({
    required this.token,
    required this.expiresAt,
    required this.role,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'] ?? '',
      expiresAt: json['expiresAt'] ?? 0,
      role: json['role'] ?? '',
    );
  }
}