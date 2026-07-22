import '../models/channel.dart';
import '../parser/m3u_parser.dart';
import 'm3u_service.dart';

class RadioRepository {
  static Future<List<Channel>> getRadios() async {
    final content = await M3UService.downloadRadio();

    return M3UParser.parse(
      content,
      category: "Rádio",
    );
  }
}