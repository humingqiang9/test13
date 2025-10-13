import 'dart:io';
import 'dart:convert';
import 'dart:math';

Future<void> fetchAndSaveData(String url, String directory) async {
  try {
    print('Fetching data from $url...');
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();

    if (response.statusCode == 200) {
      final responseBody = await response.transform(utf8.decoder).join();
      print('Data fetched successfully.');

      // Generate a random filename
      const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
      final random = Random();
      final randomName = StringBuffer();
      for (int i = 0; i < 10; i++) {
        randomName.write(chars[random.nextInt(chars.length)]);
      }
      final fileName = '${randomName.toString()}.dart';
      final filePath = Platform.path.join(directory, fileName);

      print('Saving data to $filePath...');
      final file = File(filePath);
      await file.writeAsString(responseBody);
      print('Data saved successfully to $fileName.');
    } else {
      print('Failed to fetch data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

Future<void> main() async {
  await fetchAndSaveData('https://httpbin.org/json', '/workspace');
}
