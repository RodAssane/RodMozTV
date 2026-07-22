import '../models/channel.dart';

class M3UParser {
  static List<Channel> parse(
    String content, {
    required String category,
  }) {
    final lines = content.split('\n');

    final channels = <Channel>[];

    String? name;
    String? logo;
    String? description;

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i].trim();

      if (line.startsWith('#EXTINF')) {
        name = line.split(',').last.trim();

        final logoMatch = RegExp(r'tvg-logo="([^"]*)"').firstMatch(line);
        logo = logoMatch?.group(1) ?? '';

        final groupMatch =
            RegExp(r'group-title="([^"]*)"').firstMatch(line);
        description = groupMatch?.group(1) ?? category;
      }

      if (line.startsWith('http')) {
        channels.add(
          Channel(
            name: name ?? '',
            description: description ?? category,
            logo: logo ?? '',
            url: line,
            category: category,
            isFavorite: false,
          ),
        );
      }
    }

    return channels;
  }
}