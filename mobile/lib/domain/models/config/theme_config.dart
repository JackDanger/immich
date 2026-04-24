import 'package:flutter/material.dart';

class ThemeConfig {
  static const String name = 'theme';
  static const String _modeKey = 'mode';

  final ThemeMode mode;

  const ThemeConfig({this.mode = ThemeMode.system});

  factory ThemeConfig.fromJson(Map<String, Object?> json) =>
      ThemeConfig(mode: ThemeMode.values.firstWhere((e) => e.name == json[_modeKey], orElse: () => ThemeMode.system));

  Map<String, Object?> toJson() => {_modeKey: mode.name};

  ThemeConfig copyWith({ThemeMode? mode}) => ThemeConfig(mode: mode ?? this.mode);

  @override
  bool operator ==(Object other) => identical(this, other) || (other is ThemeConfig && other.mode == mode);

  @override
  int get hashCode => mode.hashCode;

  @override
  String toString() => '$name: {$_modeKey: $mode}';
}
