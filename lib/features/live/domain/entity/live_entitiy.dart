import 'package:hive_flutter/adapters.dart';

part 'live_entitiy.g.dart';

@HiveType(typeId: 3)
class LiveEntitiy {
  @HiveField(0)
  final String name;
  @HiveField(1)
  final String streamType;
  @HiveField(2)
  final int streamId;
  @HiveField(3)
  final String streamIcon;
  @HiveField(4)
  final String add;
  @HiveField(5)
  final String categoryId;
  @HiveField(6)
  final int tvArchive;
  @HiveField(7)
  final int tvArchiveDuration;

  LiveEntitiy({
    required this.name,
    required this.streamType,
    required this.streamId,
    required this.streamIcon,
    required this.add,
    required this.categoryId,
    required this.tvArchive,
    required this.tvArchiveDuration,
  });
}
