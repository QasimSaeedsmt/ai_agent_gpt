import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/storage_keys.dart';

class DioInterceptor extends Interceptor {
  final SharedPreferences sharedPreferences;

  DioInterceptor({required this.sharedPreferences});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = sharedPreferences.getString(StorageKeys.authToken);
    final tenantId = sharedPreferences.getString(StorageKeys.tenantId);

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    if (tenantId != null && tenantId.isNotEmpty) {
      options.headers['X-Tenant-ID'] = tenantId;
    }

    options.headers['X-Device-Type'] = 'mobile';
    options.headers['X-App-Version'] = '1.0.0';

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.next(err);
  }
}