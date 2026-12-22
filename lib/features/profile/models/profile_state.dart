class ProfileState {
  final String name;
  final int age;
  final bool isDarkMode;

  const ProfileState({
    required this.name,
    required this.age,
    required this.isDarkMode,
  });

  ProfileState copyWith({String? name, int? age, bool? isDarkMode}) {
    return ProfileState(
      name: name ?? this.name,
      age: age ?? this.age,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }
}
