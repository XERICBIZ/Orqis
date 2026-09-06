class UserSettings {
  final bool notificationsEnabled;
  final bool dataSharingEnabled;
  final String themeMode; // 'system', 'light', 'dark'
  final String language;

  const UserSettings({
    this.notificationsEnabled = true,
    this.dataSharingEnabled = false,
    this.themeMode = 'system',
    this.language = 'English',
  });

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
      dataSharingEnabled: json['dataSharingEnabled'] as bool? ?? false,
      themeMode: json['themeMode'] as String? ?? 'system',
      language: json['language'] as String? ?? 'English',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notificationsEnabled': notificationsEnabled,
      'dataSharingEnabled': dataSharingEnabled,
      'themeMode': themeMode,
      'language': language,
    };
  }

  UserSettings copyWith({
    bool? notificationsEnabled,
    bool? dataSharingEnabled,
    String? themeMode,
    String? language,
  }) {
    return UserSettings(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      dataSharingEnabled: dataSharingEnabled ?? this.dataSharingEnabled,
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserSettings &&
        other.notificationsEnabled == notificationsEnabled &&
        other.dataSharingEnabled == dataSharingEnabled &&
        other.themeMode == themeMode &&
        other.language == language;
  }

  @override
  int get hashCode {
    return Object.hash(
      notificationsEnabled,
      dataSharingEnabled,
      themeMode,
      language,
    );
  }
}
