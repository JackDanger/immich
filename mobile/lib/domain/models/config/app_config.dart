import 'package:immich_mobile/domain/models/config/theme_config.dart';
import 'package:immich_mobile/domain/models/metadata_value.dart';
import 'package:immich_mobile/extensions/json_extensions.dart';

class AppConfig implements MetadataValue {
  static const String name = 'app-config';

  final ThemeConfig theme;

  const AppConfig({this.theme = const ThemeConfig()});

  factory AppConfig.fromJson(Map<String, Object?> json) =>
      AppConfig(theme: json.nested(ThemeConfig.name, ThemeConfig.fromJson));

  @override
  Map<String, Object?> toJson() => {ThemeConfig.name: theme.toJson()};

  AppConfig copyWith({ThemeConfig? theme}) => AppConfig(theme: theme ?? this.theme);

  @override
  bool operator ==(Object other) => identical(this, other) || (other is AppConfig && other.theme == theme);

  @override
  int get hashCode => theme.hashCode;

  @override
  String toString() => '$name: {${ThemeConfig.name}: $theme}';
}
