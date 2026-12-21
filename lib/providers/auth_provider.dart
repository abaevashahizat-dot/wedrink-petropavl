import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthProvider extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;

  User? get currentUser => _supabase.auth.currentUser;
  bool get isLoggedIn => currentUser != null;

  String _userName = '';
  String _userPhone = '';
  int _stamps = 0;
  bool _isLoading = false;

  String get userName => _userName;
  String get userPhone => _userPhone;
  int get stamps => _stamps;
  bool get isLoading => _isLoading;

  AuthProvider() {
    _loadProfile();
  }

  // Преобразуем телефон в служебный email для стандартного Supabase Auth
  String _phoneToEmail(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    return '$digits@wedrink-petropavl.app';
  }

  Future<void> _loadProfile() async {
    final user = currentUser;
    if (user == null) return;
    try {
      final data = await _supabase
          .from('profiles')
          .select()
          .eq('id', user.id)
          .maybeSingle();
      if (data != null) {
        _userName = data['name'] ?? '';
        _userPhone = data['phone'] ?? '';
        _stamps = data['stamps'] ?? 0;
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<String?> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      final res = await _supabase.auth.signUp(
        email: _phoneToEmail(phone),
        password: password,
      );
      final user = res.user;
      if (user != null) {
        await _supabase.from('profiles').insert({
          'id': user.id,
          'name': name.trim(),
          'phone': phone.trim(),
          'stamps': 0,
        });
        _userName = name.trim();
        _userPhone = phone.trim();
        _stamps = 0;
      }
      return null;
    } on AuthException catch (e) {
      return e.message;
    } catch (e) {
      return 'Ошибка регистрации: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> login({
    required String phone,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _supabase.auth.signInWithPassword(
        email: _phoneToEmail(phone),
        password: password,
      );
      await _loadProfile();
      return null;
    } on AuthException catch (e) {
      return e.message;
    } catch (e) {
      return 'Неверный номер или пароль';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _supabase.auth.signOut();
    _userName = '';
    _userPhone = '';
    _stamps = 0;
    notifyListeners();
  }

  // Удаление данных профиля (требование App Store Review Guideline 5.1.1(v))
  Future<void> deleteAccount() async {
    final user = currentUser;
    if (user == null) return;
    await _supabase.from('orders').delete().eq('user_id', user.id);
    await _supabase.from('profiles').delete().eq('id', user.id);
    await logout();
  }
}
