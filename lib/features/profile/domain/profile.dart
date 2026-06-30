/// User profile model.
class Profile {
  final String id; // == auth.users.id
  final String? displayName;
  final String? avatarUrl;
  final double? weightKg;
  final String units; // 'metric' | 'imperial'
  final String theme; // 'light' | 'dark' | 'system'
  final String language; // e.g. 'en', 'uk', ...
  final DateTime updatedAt;

  Profile({
    required this.id,
    this.displayName,
    this.avatarUrl,
    this.weightKg,
    required this.units,
    required this.theme,
    required this.language,
    required this.updatedAt,
  });

  /// Copy with partial updates (for edit forms).
  Profile copyWith({
    String? displayName,
    String? avatarUrl,
    double? weightKg,
    String? units,
    String? theme,
    String? language,
    DateTime? updatedAt,
  }) {
    return Profile(
      id: id,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      weightKg: weightKg ?? this.weightKg,
      units: units ?? this.units,
      theme: theme ?? this.theme,
      language: language ?? this.language,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Profile &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          displayName == other.displayName &&
          avatarUrl == other.avatarUrl &&
          weightKg == other.weightKg &&
          units == other.units &&
          theme == other.theme &&
          language == other.language &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      displayName.hashCode ^
      avatarUrl.hashCode ^
      weightKg.hashCode ^
      units.hashCode ^
      theme.hashCode ^
      language.hashCode ^
      updatedAt.hashCode;
}
