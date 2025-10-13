import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<void> fetchDataAndSave() async {
  const String url = 'https://httpbin.org/json'; // 一个返回JSON数据的示例API

  try {
    print('正在从 $url 获取数据...');
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      print('数据获取成功！');

      // 生成一个随机文件名
      const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
      final random = Random();
      String randomFileName = 'random_output_';
      for (int i = 0; i < 10; i++) {
        randomFileName += chars[random.nextInt(chars.length)];
      }
      randomFileName += '.dart';

      // 将获取到的数据（作为字符串）写入随机命名的文件
      final file = File('/workspace/dart_async_project/$randomFileName');
      await file.writeAsString(response.body);
      print('数据已保存到文件: $randomFileName');
    } else {
      print('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
  }
}

void main() async {
  await fetchDataAndSave();
}