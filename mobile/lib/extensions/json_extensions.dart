extension JsonHelper on Map<String, Object?> {
  /// Reads a nested JSON object under [key] and passes it to [fromJson],
  /// defaulting to an empty map when the key is absent. Keeps nested-field
  /// deserialization to one line per field.
  T nested<T>(String key, T Function(Map<String, Object?>) fromJson) {
    return fromJson((this[key] as Map<String, Object?>?) ?? const {});
  }
}
