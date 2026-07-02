// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../config/api_config.dart';
import '../models/auth_result.dart';
import '../models/user.dart';

class AuthController extends GetxController {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: ApiConfig.baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  ));

  final GetStorage _storage = GetStorage();

  final _token = RxString('');
  final _user = Rx<User?>(null);
  final _error = RxString('');
  final _isLoading = false.obs;

  String get token => _token.value;
  User? get user => _user.value;
  String get error => _error.value;
  bool get isLoading => _isLoading.value;
  bool get isLoggedIn => _token.value.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (o) => print(o.toString()),
    ));
    _loadToken();
  }

  void _loadToken() {
    final savedToken = _storage.read<String>('access_token') ?? '';
    if (savedToken.isNotEmpty) {
      _token.value = savedToken;
      _dio.options.headers['Authorization'] = 'Bearer $savedToken';
    }
  }

  void _setToken(String token) {
    _token.value = token;
    _storage.write('access_token', token);
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void clearError() {
    _error.value = '';
  }

  Future<bool> login(String email, String password) async {
    _isLoading.value = true;
    _error.value = '';
    print('Login API called');

    try {
      final response = await _dio.post(
        ApiConfig.login,
        data: {'email': email, 'password': password},
      );

      print('Login success');
      final authResult =
          AuthResult.fromJson(response.data['data'] as Map<String, dynamic>);

      _setToken(authResult.accessToken);
      print('Token saved');

      _user.value = authResult.user;
      _isLoading.value = false;

      print('Redirecting to Home');
      Get.offAllNamed('/home');
      return true;
    } on DioException catch (e) {
      String msg = 'An error occurred. Please try again.';
      if (e.response != null && e.response?.data is Map) {
        final body = e.response!.data as Map;
        if (body['message'] != null) {
          msg = body['message'].toString();
        }
      }
      _error.value = msg;
      _isLoading.value = false;
      return false;
    } catch (e) {
      _error.value = 'An unexpected error occurred';
      _isLoading.value = false;
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading.value = true;
    _error.value = '';
    print('Register API called');

    try {
      final response = await _dio.post(
        ApiConfig.register,
        data: {'name': name, 'email': email, 'password': password},
      );

      print('Register success');
      final authResult =
          AuthResult.fromJson(response.data['data'] as Map<String, dynamic>);

      _setToken(authResult.accessToken);
      print('Token saved');

      _user.value = authResult.user;
      _isLoading.value = false;

      print('Redirecting to Home');
      Get.offAllNamed('/home');
      return true;
    } on DioException catch (e) {
      String msg = 'An error occurred. Please try again.';
      if (e.response != null && e.response?.data is Map) {
        final body = e.response!.data as Map;
        if (body['message'] != null) {
          msg = body['message'].toString();
        }
      }
      _error.value = msg;
      _isLoading.value = false;
      return false;
    } catch (e) {
      _error.value = 'An unexpected error occurred';
      _isLoading.value = false;
      return false;
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post(ApiConfig.logout);
    } catch (_) {}
    _token.value = '';
    _user.value = null;
    _dio.options.headers.remove('Authorization');
    _storage.remove('access_token');
    Get.offAllNamed('/login');
  }

  Future<bool> updateProfile(String name) async {
    try {
      final response = await _dio.patch(
        ApiConfig.me,
        data: {'name': name},
      );
      _user.value =
          User.fromJson(response.data['data'] as Map<String, dynamic>);
      return true;
    } catch (e) {
      _error.value = 'Failed to update profile';
      return false;
    }
  }

  Future<bool> tryAutoLogin() async {
    final savedToken = _storage.read<String>('access_token') ?? '';
    if (savedToken.isEmpty) return false;

    _token.value = savedToken;
    _dio.options.headers['Authorization'] = 'Bearer $savedToken';

    try {
      final response = await _dio.get(ApiConfig.me);
      _user.value =
          User.fromJson(response.data['data'] as Map<String, dynamic>);
      return true;
    } catch (_) {
      _token.value = '';
      _user.value = null;
      _dio.options.headers.remove('Authorization');
      _storage.remove('access_token');
      return false;
    }
  }
}
