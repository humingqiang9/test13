import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

/// An asynchronous function to fetch data from a URL and save it to a randomly named .dart file.
Future<void> fetchDataAndSave() async {
  const String url = 'https://jsonplaceholder.typicode.com/todos/1';

  try {
    print('Fetching data from $url...');
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      print('Data fetched successfully. Status: ${response.statusCode}');
      final data = jsonDecode(response.body);

      // Generate a random filename
      final random = DateTime.now().millisecondsSinceEpoch;
      final filename = '/workspace/dart_async_project/lib/random_data_$random.dart';

      print('Saving data to $filename...');
      final file = File(filename);
      await file.writeAsString('/// Auto-generated file with fetched data.\n\n'
          'const Map<String, dynamic> fetchedData = $data;\n');

      print('Data successfully saved to $filename.');
    } else {
      print('Failed to fetch data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

void main() async {
  await fetchDataAndSave();
}