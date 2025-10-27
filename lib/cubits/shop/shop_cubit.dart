import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/shop/shop_state.dart';
import 'package:test_task/services/storage_service.dart';

class ShopCubit extends Cubit<ShopState> {
  final StorageService _storageService;

  ShopCubit(this._storageService) : super(const ShopState());

  void loadShopData() {
    final balance = _storageService.getCoinBalance();
    final selected = _storageService.getSelectedAvatar();
    final purchased = _storageService.getPurchasedAvatars();

    emit(
      state.copyWith(
        coinBalance: balance,
        selectedAvatarPath: selected,
        purchasedAvatarPaths: purchased,
      ),
    );
  }

  Future<void> addCoins(int amount) async {
    final newBalance = state.coinBalance + amount;
    await _storageService.saveCoinBalance(newBalance);
    emit(state.copyWith(coinBalance: newBalance));
  }

  Future<void> buyAvatar(String avatarPath, int price) async {
    if (state.coinBalance >= price &&
        !state.purchasedAvatarPaths.contains(avatarPath)) {
      emit(state.copyWith(isProcessingPurchase: true));

      final newBalance = state.coinBalance - price;
      final newPurchasedList = [...state.purchasedAvatarPaths, avatarPath];

      await _storageService.saveCoinBalance(newBalance);
      await _storageService.savePurchasedAvatars(newPurchasedList);

      emit(
        state.copyWith(
          coinBalance: newBalance,
          purchasedAvatarPaths: newPurchasedList,
          isProcessingPurchase: false,
        ),
      );
    }
  }

  Future<void> selectAvatar(String avatarPath) async {
    if (state.purchasedAvatarPaths.contains(avatarPath)) {
      await _storageService.saveSelectedAvatar(avatarPath);
      emit(state.copyWith(selectedAvatarPath: avatarPath));
    }
  }
}
