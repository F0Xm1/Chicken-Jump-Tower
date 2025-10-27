import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/profile/profile_state.dart';
import 'package:test_task/services/storage_service.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final StorageService _storageService;

  ProfileCubit(this._storageService)
    : super(const ProfileState(username: '', email: ''));

  void loadProfile() {
    emit(state.copyWith(isLoading: true));
    final username = _storageService.getUsername();
    final email = _storageService.getEmail();
    emit(state.copyWith(username: username, email: email, isLoading: false));
  }

  Future<void> saveProfile(String newName, String newEmail) async {
    emit(state.copyWith(isLoading: true));
    await _storageService.saveUsername(newName);
    await _storageService.saveEmail(newEmail);
    emit(state.copyWith(username: newName, email: newEmail, isLoading: false));
  }
}
