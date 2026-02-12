import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../models/usaha.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  User? _user;
  Usaha? _usaha;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  Usaha? get usaha => _usaha;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  Future<bool> checkAuth() async {
    try {
      final token = await _apiService.getToken();
      if (token == null) return false;

      final data = await _apiService.getUserInfo();
      _user = User.fromJson(data['user']);
      if (data['usaha'] != null) {
        _usaha = Usaha.fromJson(data['usaha']);
      }
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String namaUsaha,
    required String kategori,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final data = await _apiService.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        namaUsaha: namaUsaha,
        kategori: kategori,
      );

      _user = User.fromJson(data['data']['user']);
      _usaha = Usaha.fromJson(data['data']['usaha']);
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final data = await _apiService.login(
        email: email,
        password: password,
      );

      _user = User.fromJson(data['data']['user']);
      if (data['data']['usaha'] != null) {
        _usaha = Usaha.fromJson(data['data']['usaha']);
      }
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _apiService.logout();
    } catch (e) {
      // Ignore error, logout anyway
    }

    _user = null;
    _usaha = null;
    _isLoading = false;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}