import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步获取网络数据的函数
Future<Map<String, dynamic>?> fetchDataFromNetwork(String url) async {
  try {
    final uri = Uri.parse(url);
    final httpClient = HttpClient();
    final request = await httpClient.getUrl(uri);
    final response = await request.close();

    if (response.statusCode == HttpStatus.ok) {
      final responseBody = await response.transform(utf8.decoder).join();
      httpClient.close();
      return jsonDecode(responseBody) as Map<String, dynamic>;
    } else {
      print('请求失败，状态码: ${response.statusCode}');
      httpClient.close();
      return null;
    }
  } catch (e) {
    print('网络请求发生错误: $e');
    return null;
  }
}

/// 生成随机文件名
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random();
  final buffer = StringBuffer();
  for (int i = 0; i < 10; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  return '${buffer.toString()}.dart';
}

void main() async {
  print('开始获取网络数据...');
  final data = await fetchDataFromNetwork('https://httpbin.org/json');

  if (data != null) {
    print('数据获取成功，正在保存...');
    final randomFileName = generateRandomFileName();
    final filePath = '/workspace/dart_async_project/bin/$randomFileName';
    final file = File(filePath);
    await file.writeAsString('/// 数据保存于 ${DateTime.now()}\n\nfinal networkData = ${data.toString()};\n');
    print('数据已保存到 $filePath');
  } else {
    print('数据获取失败，无法保存。');
  }
}