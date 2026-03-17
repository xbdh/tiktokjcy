import 'package:dio/dio.dart';
import 'package:tiktokjcy/common/utilities/utilities.dart';

class DioClient {
  const DioClient({
    required Dio dio,
  }) : _dio = dio;
  final Dio _dio;
  Future<void> call() async {
    // Implement your API call logic here using _dio
    await _dio.get(
      'https://api.sampleapis.com/avatar/info',
      //data: {'key': 'value'},
    ).then((response) {
      logI('API call successful: ${response.data}');
      // Handle response
    }).catchError((error) {
      logE('API call failed: $error');
      // Handle error
    });
  }
}
