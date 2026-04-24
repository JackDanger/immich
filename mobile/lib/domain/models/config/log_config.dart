import 'package:immich_mobile/domain/models/log.model.dart';

class LogConfig {
  static const String name = 'log';
  static const String _levelKey = 'level';

  final LogLevel level;

  const LogConfig({this.level = LogLevel.info});

  factory LogConfig.fromJson(Map<String, Object?> json) =>
      LogConfig(level: LogLevel.values.firstWhere((e) => e.name == json[_levelKey], orElse: () => LogLevel.info));

  Map<String, Object?> toJson() => {_levelKey: level.name};

  LogConfig copyWith({LogLevel? level}) => LogConfig(level: level ?? this.level);

  @override
  bool operator ==(Object other) => identical(this, other) || (other is LogConfig && other.level == level);

  @override
  int get hashCode => level.hashCode;

  @override
  String toString() => '$name: {$_levelKey: $level}';
}
