import 'package:flutter/foundation.dart';

@immutable
class ShopState {
  final int coinBalance;
  final String selectedAvatarPath;
  final List<String> purchasedAvatarPaths;
  final bool isProcessingPurchase;

  const ShopState({
    this.coinBalance = 1000,
    this.selectedAvatarPath = 'assets/images/chicken.png',
    this.purchasedAvatarPaths = const ['assets/images/chicken.png'],
    this.isProcessingPurchase = false,
  });

  ShopState copyWith({
    int? coinBalance,
    String? selectedAvatarPath,
    List<String>? purchasedAvatarPaths,
    bool? isProcessingPurchase,
  }) {
    return ShopState(
      coinBalance: coinBalance ?? this.coinBalance,
      selectedAvatarPath: selectedAvatarPath ?? this.selectedAvatarPath,
      purchasedAvatarPaths: purchasedAvatarPaths ?? this.purchasedAvatarPaths,
      isProcessingPurchase: isProcessingPurchase ?? this.isProcessingPurchase,
    );
  }
}
