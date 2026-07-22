import 'package:http/http.dart' as http;

class M3UService {
  static const String tvUrl =
      'https://raw.githubusercontent.com/RodAssane/Mozambique-IPTV/main/playlist/tv.m3u';

  static const String radioUrl =
      'https://raw.githubusercontent.com/RodAssane/Mozambique-IPTV/main/playlist/radio.m3u';

  static Future<String> downloadTV() async {
    final response = await http.get(Uri.parse(tvUrl));

    if (response.statusCode != 200) {
      throw Exception('Não foi possível descarregar a playlist da TV.');
    }

    return response.body;
  }

  static Future<String> downloadRadio() async {
    final response = await http.get(Uri.parse(radioUrl));

    if (response.statusCode != 200) {
      throw Exception('Não foi possível descarregar a playlist da Rádio.');
    }

    return response.body;
  }
}