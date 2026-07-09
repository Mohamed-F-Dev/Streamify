import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';

class LiveMode extends LiveEntitiy {
  final int num;
  final String customSid;

  LiveMode({
    required this.num,
    required this.customSid,
    required super.name,
    required super.streamType,
    required super.streamId,
    required super.streamIcon,
    required super.add,
    required super.categoryId,
    required super.tvArchive,
    required super.tvArchiveDuration,
  });
  // ignore: prefer_final_parameters
  factory LiveMode.fromjson(Map<String, dynamic> json) {
    return LiveMode(
      num: json["num"] ?? 0,
      customSid: json["custom_sid"] ?? "",
      name: json["name"] ?? "",
      streamType: json["stream_type"] ?? "",
      streamId: json["stream_id"] ?? 0,
      streamIcon: json["stream_icon"] ?? "",
      add: json["added"] ?? "",
      categoryId: json["category_id"] ?? "",
      tvArchive: json["tv_archive"] ?? 0,
      tvArchiveDuration: json["tv_archive_duration"] ?? 0,
    );
  }
}
