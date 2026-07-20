import '../models/channel.dart';

class ChannelsRepository {
  static final List<Channel> channels = [
    const Channel(
      name: "TVM",
      logo: "",
      url: "https://stream.tvm.co.mz/hls/tvm/playlist.m3u8",
      category: "Televisão",
    ),

    const Channel(
      name: "TVM Internacional",
      logo: "",
      url: "https://stream.tvm.co.mz/hls/tvmi/playlist.m3u8",
      category: "Televisão",
    ),

    const Channel(
      name: "STV",
      logo: "",
      url: "",
      category: "Televisão",
    ),

    const Channel(
      name: "TIM",
      logo: "",
      url: "",
      category: "Televisão",
    ),
  ];
}