import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/profile_state.dart';

class ProfileNotifier extends Notifier<ProfileState> {
  @override
  ProfileState build() {
    return const ProfileState(name: 'Sakib', age: 25, isDarkMode: false);
  }

  void changeName(String newName) {
    state = state.copyWith(name: newName);
  }

  void increaseAge() {
    state = state.copyWith(age: state.age + 1);
  }

  void toggleTheme() {
    state = state.copyWith(isDarkMode: !state.isDarkMode);
  }
}

final profileProvider = NotifierProvider<ProfileNotifier, ProfileState>(
  ProfileNotifier.new,
);
