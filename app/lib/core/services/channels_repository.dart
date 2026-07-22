import '../models/channel.dart';
import '../parser/m3u_parser.dart';
import 'm3u_service.dart';

class ChannelsRepository {
  static Future<List<Channel>> getChannels() async {
    final content = await M3UService.downloadTV();

    return M3UParser.parse(
      content,
      category: "TV",
    );
  }
}