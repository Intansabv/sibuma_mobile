class ApiConfig {
  // Untuk Android Emulator
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  
  // Untuk Device Fisik (ganti dengan IP komputer Anda)
  // static const String baseUrl = 'http://192.168.1.xxx:8000/api';
  
  static const String register = '/register';
  static const String login = '/login';
  static const String logout = '/logout';
  static const String me = '/me';
  static const String pendapatan = '/pendapatan';
  static const String statistics = '/pendapatan/statistics';
}