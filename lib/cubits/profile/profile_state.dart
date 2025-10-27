import 'package:flutter/foundation.dart';

@immutable
class ProfileState {
  final String username;
  final String email;
  final bool isLoading;

  const ProfileState({
    required this.username,
    required this.email,
    this.isLoading = false,
  });

  ProfileState copyWith({String? username, String? email, bool? isLoading}) {
    return ProfileState(
      username: username ?? this.username,
      email: email ?? this.email,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
