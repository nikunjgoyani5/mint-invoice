import '../../../exports.dart';

class TokenInterceptor extends Interceptor {
  @override
  onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    options.headers['Authorization'] = 'Bearer ${StorageService.getToken()}';

    return handler.next(options);
  }
}
