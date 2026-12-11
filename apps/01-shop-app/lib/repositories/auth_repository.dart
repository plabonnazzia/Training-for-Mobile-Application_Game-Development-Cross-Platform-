import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/http_exception.dart';

class AuthSession {
  const AuthSession({
    required this.token,
    required this.userId,
    required this.email,
    required this.expiryDate,
  });

  factory AuthSession.demo() {
    return AuthSession(
      token: 'demo-token-dokan',
      userId: 'demo-user',
      email: 'demo@dokan.local',
      expiryDate: DateTime.now().toUtc().add(const Duration(hours: 2)),
    );
  }

  factory AuthSession.fromJson(Map<String, dynamic> json) {
    final expiresIn = (json['expiresIn'] as num?)?.toInt() ?? 3600;
    final expiry = json['expiryDate'] != null
        ? DateTime.parse(json['expiryDate'] as String).toUtc()
        : DateTime.now().toUtc().add(Duration(seconds: expiresIn));
    return AuthSession(
      token: json['token'] as String,
      userId: json['userId'] as String,
      email: (json['email'] as String?) ?? '',
      expiryDate: expiry,
    );
  }

  final String token;
  final String userId;
  final String email;
  final DateTime expiryDate;

  bool get isValid =>
      token.isNotEmpty && expiryDate.isAfter(DateTime.now().toUtc());

  Map<String, dynamic> toJson() => {
        'token': token,
        'userId': userId,
        'email': email,
        'expiryDate': expiryDate.toIso8601String(),
      };
}

abstract class AuthRepository {
  Future<AuthSession> signup({
    required String email,
    required String password,
  });

  Future<AuthSession> login({
    required String email,
    required String password,
  });
}

class MockAuthRepository implements AuthRepository {
  final Map<String, String> _users = {
    'demo@dokan.local': 'demo1234',
  };

  @override
  Future<AuthSession> signup({
    required String email,
    required String password,
  }) async {
    final normalized = email.trim().toLowerCase();
    if (_users.containsKey(normalized)) {
      throw const AppHttpException('Email is already registered.', statusCode: 409);
    }
    if (password.length < 6) {
      throw const AppHttpException(
        'Password must be at least 6 characters.',
        statusCode: 400,
      );
    }
    _users[normalized] = password;
    return AuthSession(
      token: 'mock-token-${normalized.hashCode.abs()}',
      userId: 'user-${normalized.hashCode.abs()}',
      email: normalized,
      expiryDate: DateTime.now().toUtc().add(const Duration(hours: 1)),
    );
  }

  @override
  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    final normalized = email.trim().toLowerCase();
    if (normalized == 'fail@test.com') {
      throw const AppHttpException('Invalid email or password.', statusCode: 401);
    }
    final stored = _users[normalized];
    if (stored != null && stored != password) {
      throw const AppHttpException('Invalid email or password.', statusCode: 401);
    }
    if (password.length < 6) {
      throw const AppHttpException('Invalid email or password.', statusCode: 401);
    }
    return AuthSession(
      token: normalized == 'demo@dokan.local'
          ? 'demo-token-dokan'
          : 'mock-token-${normalized.hashCode.abs()}',
      userId: normalized == 'demo@dokan.local'
          ? 'demo-user'
          : 'user-${normalized.hashCode.abs()}',
      email: normalized,
      expiryDate: DateTime.now().toUtc().add(const Duration(hours: 1)),
    );
  }
}

class HttpAuthRepository implements AuthRepository {
  HttpAuthRepository({
    required this.baseUrl,
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  Future<AuthSession> _authenticate(
    String endpoint,
    String email,
    String password,
  ) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    final res = await _client.post(
      uri,
      headers: const {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email.trim(),
        'password': password,
      }),
    );
    final decoded = jsonDecode(res.body) as Map<String, dynamic>;
    if (res.statusCode != 200 && res.statusCode != 201) {
      throw AppHttpException(
        (decoded['error'] as String?) ?? 'Authentication failed',
        statusCode: res.statusCode,
      );
    }
    return AuthSession.fromJson({
      ...decoded,
      'email': email.trim(),
    });
  }

  @override
  Future<AuthSession> signup({
    required String email,
    required String password,
  }) {
    return _authenticate('/auth/signup', email, password);
  }

  @override
  Future<AuthSession> login({
    required String email,
    required String password,
  }) {
    return _authenticate('/auth/login', email, password);
  }
}
