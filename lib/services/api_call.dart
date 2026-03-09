import 'dart:convert';
import 'package:http/http.dart' as https;
import 'package:spaclubapp/constant.dart';

class ApiCall {

  Future globalApiCall(context, url, method, body) async {
    var headers = {
      'Content-Type': 'application/json',
    };
    var request = https.Request('$method', Uri.parse('$baseUrl/$url'));

    if (body != null) {
      request.body = json.encode(body);
    }
    request.headers.addAll(headers);

    https.StreamedResponse response = await request.send();

    return response;
  }
}
