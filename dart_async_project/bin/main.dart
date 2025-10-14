import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件的函数
Future<void> fetchAndSaveData() async {
  try {
    print('正在获取网络数据...');
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts/1'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('数据获取成功: ${data['title']}');

      // 生成随机文件名
      String randomFileName = 'random_output_${DateTime.now().millisecondsSinceEpoch}.dart';
      String filePath = '/workspace/dart_async_project/bin/$randomFileName';

      // 将数据写入文件
      await File(filePath).writeAsString('/// Generated file\n\n// Data from network:\n${jsonEncode(data)}\n');

      print('数据已保存到 $filePath');
    } else {
      print('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
  }
}

void main() async {
  await fetchAndSaveData();
}