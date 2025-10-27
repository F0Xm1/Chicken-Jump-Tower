import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/profile/profile_cubit.dart';
import 'package:test_task/cubits/profile/profile_state.dart';
import 'package:test_task/cubits/shop/shop_cubit.dart';
import 'package:test_task/cubits/shop/shop_state.dart';
import 'package:test_task/screens/profile/widgets /profile_form_card.dart';
import 'package:test_task/screens/profile/widgets /saved_animation_overlay.dart';
import 'package:test_task/widgets/custom_button.dart';
import 'package:test_task/widgets/game_background.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  late AnimationController _popupAnimationController;
  late Animation<double> _scaleAnimation;
  late AnimationController _emojiAnimationController;
  late Animation<double> _emojiRotationAnimation;

  @override
  void initState() {
    super.initState();
    _popupAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _scaleAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _popupAnimationController,
        curve: Curves.elasticOut,
      ),
    );
    _emojiAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _emojiRotationAnimation = Tween<double>(begin: -0.05, end: 0.05).animate(
      CurvedAnimation(
        parent: _emojiAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _popupAnimationController.dispose();
    _emojiAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GameBackground(
      imagePath: 'assets/images/fire_wall3.png',
      child: Stack(
        children: [
          Positioned(
            top: 20,
            left: 20,
            child: CustomButton(
              imagePath: 'assets/images/back.png',
              width: screenWidth * 0.15,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: BlocBuilder<ShopCubit, ShopState>(
                builder: (context, shopState) {
                  final avatarPath = shopState.selectedAvatarPath;

                  return BlocConsumer<ProfileCubit, ProfileState>(
                    listenWhen: (previous, current) {
                      return previous.isLoading && !current.isLoading;
                    },
                    listener: (context, state) {
                      _popupAnimationController.forward().then((_) {
                        _emojiAnimationController.repeat(reverse: true);
                        Future.delayed(
                          const Duration(seconds: 1, milliseconds: 5),
                          () {
                            if (mounted) {
                              _popupAnimationController.reverse();
                              _emojiAnimationController.stop();
                            }
                          },
                        );
                      });
                    },
                    buildWhen: (previous, current) {
                      return previous.isLoading != current.isLoading ||
                          previous.username.isEmpty;
                    },
                    builder: (context, profileState) {
                      if (_nameController.text.isEmpty &&
                          profileState.username.isNotEmpty) {
                        _nameController.text = profileState.username;
                      }
                      if (_emailController.text.isEmpty &&
                          profileState.email.isNotEmpty) {
                        _emailController.text = profileState.email;
                      }
                      return ProfileFormCard(
                        state: profileState,
                        nameController: _nameController,
                        emailController: _emailController,
                        avatarPath: avatarPath,
                        onSave: () {
                          final name = _nameController.text;
                          final email = _emailController.text;
                          context.read<ProfileCubit>().saveProfile(name, email);
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
          SavedAnimationOverlay(
            scaleAnimation: _scaleAnimation,
            emojiRotationAnimation: _emojiRotationAnimation,
          ),
        ],
      ),
    );
  }
}
