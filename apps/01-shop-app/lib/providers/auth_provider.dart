import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({
    AuthRepository? repository,
    AuthSession? initialSession,
  })  : _repository = repository ?? MockAuthRepository(),
        _session = initialSession;

  static const String _storageKey = 'dokan_auth_session';

  final AuthRepository _repository;
  AuthSession? _session;
  Timer? _authTimer;

  bool get isAuth => _session != null && _session!.isValid;
  String? get token => isAuth ? _session?.token : null;
  String? get userId => isAuth ? _session?.userId : null;
  String? get email => isAuth ? _session?.email : null;
  DateTime? get expiryDate => _session?.expiryDate;

  Future<void> signup(String email, String password) async {
    final session = await _repository.signup(email: email, password: password);
    await _applySession(session);
  }

  Future<void> login(String email, String password) async {
    final session = await _repository.login(email: email, password: password);
    await _applySession(session);
  }

  Future<void> loginDemo() async {
    await login('demo@dokan.local', 'demo1234');
  }

  Future<bool> tryAutoLogin() async {
    if (isAuth) return true;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return false;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final restored = AuthSession.fromJson(map);
      if (!restored.isValid) {
        await prefs.remove(_storageKey);
        return false;
      }
      _session = restored;
      _scheduleAutoLogout();
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> logout() async {
    _authTimer?.cancel();
    _authTimer = null;
    _session = null;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }

  Future<void> _applySession(AuthSession session) async {
    _session = session;
    _scheduleAutoLogout();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(session.toJson()));
  }

  void _scheduleAutoLogout() {
    _authTimer?.cancel();
    final expiry = _session?.expiryDate;
    if (expiry == null) return;
    final remaining = expiry.difference(DateTime.now().toUtc());
    if (remaining <= Duration.zero) {
      logout();
      return;
    }
    _authTimer = Timer(remaining, () {
      logout();
    });
  }

  @override
  void dispose() {
    _authTimer?.cancel();
    super.dispose();
  }
}
