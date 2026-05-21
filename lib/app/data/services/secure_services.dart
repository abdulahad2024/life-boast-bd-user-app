import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:life_boost_bd/app/core/config/api_url.dart';

class SecureOrderService {
  static const String baseUrl = "https://yourdomain.com/api";

  // অর্ডার সাবমিট করার মেথড
  static Future<http.Response> submitOrder({
    required String token,
    required Map<String, String> fields,
    required List<File> imageFiles,
  }) async {
    var uri = Uri.parse(ApiUrl.secureOrderStore);
    var request = http.MultipartRequest('POST', uri);

    // হেডার
    request.headers.addAll({
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });

    // টেক্সট ফিল্ডস
    request.fields.addAll(fields);

    // ইমেজ ফাইলস
    for (var file in imageFiles) {
      request.files.add(await http.MultipartFile.fromPath(
        'images[]',
        file.path,
        contentType: MediaType('image', 'jpeg'),
      ));
    }

    var streamedResponse = await request.send();
    return await http.Response.fromStream(streamedResponse);
  }
}