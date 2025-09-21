import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;
import 'package:http_parser/http_parser.dart';
import 'package:pluto_app/data/enums/request_type.dart';

class NetworkUtil {
  static String baseUrl = 'https://www.freetogame.com/api/';
  // static String baseUrl = 'https://pr-game-production.up.railway.app/';

  static Future<dynamic> sendRequest({
    required RequestType type,
    required String route,
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
    Map<String, String>? headers,
  }) async {
    var url = Uri.https(baseUrl, route, params);
    http.Response response;

    switch (type) {
      case RequestType.GET:
        response = await http.get(url, headers: headers);
        break;
      case RequestType.POST:
        response = await http.post(
          url,
          body: jsonEncode(body),
          headers: headers,
        );
        break;
      case RequestType.DELETE:
        response = await http.delete(
          url,
          body: jsonEncode(body),
          headers: headers,
        );
        break;
      case RequestType.PUT:
        response = await http.put(
          url,
          body: jsonEncode(body),
          headers: headers,
        );
        break;
    }

    Map<String, dynamic> jsonResponse = {};
    dynamic result;
    String decodedBody = Utf8Codec().decode(response.bodyBytes);

    try {
      result = jsonDecode(decodedBody);
    } catch (e) {}

    jsonResponse.putIfAbsent(
      'response',
      () => result ?? {'message': decodedBody},
    );

    jsonResponse.putIfAbsent('statusCode', () => response.statusCode);

    return jsonResponse;
  }

  static Future<dynamic> sendMultipartRequest({
    required String route,
    required RequestType type,
    Map<String, String>? headers,
    Map<String, dynamic>? params,
    Map<String, String>? fields, //!Text,
    Map<String, String>? files, //*File,
    //!{ "image_cover":"C://user/image.png" , "image_profile":"C://user/image.png"}
  }) async {
    try {
      //!"POST"
      var request = http.MultipartRequest(
        type.toString(),
        Uri.https(baseUrl, route, params),
      );

      var filesKeyList = files!.keys.toList();
      var filesNameList = files.values.toList();

      for (int i = 0; i < filesNameList.length; i++) {
        if (filesNameList[i].isNotEmpty) {
          var multipartFile = http.MultipartFile.fromPath(
            filesKeyList[i], //! image_profile
            filesNameList[i], //* File path
            filename: path.basename(filesNameList[i]),
            contentType: getContentType(filesNameList[i]),
          );
          request.files.add(await multipartFile);
        }
      }

      //? C://user/images/user.png
      //* path.basename(C://user/images/user.png) => user.png

      request.fields.addAll(fields!); //? (Text type) first_name => Hazem
      request.headers.addAll(headers ?? {});

      var response = await request.send();
      var value = await response.stream.bytesToString();

      Map<String, dynamic> responseJson = {};
      responseJson.putIfAbsent('statusCode', () => response.statusCode);
      responseJson.putIfAbsent('response', () => jsonDecode(value));

      return responseJson;
    } catch (error) {}
  }

  static MediaType getContentType(String name) {
    //!=> user.png
    //!=> user.png.split('.')  ["user","png"]
    //!=> ["user","png"].last => Png

    var ext = name.split('.').last;
    if (ext == "png" || ext == "jpeg") {
      return MediaType.parse("image/*");
    } else if (ext == 'pdf') {
      return MediaType.parse("application/pdf");
    } else {
      return MediaType.parse("image/jpg");
    }
  }
}
