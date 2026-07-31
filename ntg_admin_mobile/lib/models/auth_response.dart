class AuthResponse {
  final String token;
  final int expiresAt;
  final String role;
  final int userId;

  AuthResponse({
    required this.token,
    required this.expiresAt,
    required this.role,
    required this.userId,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    final rawUserId = json['userId'];
    return AuthResponse(
      token: json['token'] ?? '',
      expiresAt: json['expiresAt'] ?? 0,
      role: json['role'] ?? '',
      userId:
          rawUserId is int ? rawUserId : int.tryParse('${rawUserId ?? 1}') ?? 1,
    );
  }
}
