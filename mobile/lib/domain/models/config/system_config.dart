import 'package:immich_mobile/domain/models/config/log_config.dart';
import 'package:immich_mobile/domain/models/metadata_value.dart';
import 'package:immich_mobile/extensions/json_extensions.dart';

class SystemConfig implements MetadataValue {
  static const String name = 'system-config';

  final LogConfig log;

  const SystemConfig({this.log = const LogConfig()});

  factory SystemConfig.fromJson(Map<String, Object?> json) =>
      SystemConfig(log: json.nested(LogConfig.name, LogConfig.fromJson));

  @override
  Map<String, Object?> toJson() => {LogConfig.name: log.toJson()};

  SystemConfig copyWith({LogConfig? log}) => SystemConfig(log: log ?? this.log);

  @override
  bool operator ==(Object other) => identical(this, other) || (other is SystemConfig && other.log == log);

  @override
  int get hashCode => log.hashCode;

  @override
  String toString() => '$name: {${LogConfig.name}: $log}';
}
