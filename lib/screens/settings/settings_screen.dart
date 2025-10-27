import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task/cubits/settings/settings_cubit.dart';
import 'package:test_task/cubits/settings/settings_state.dart';
import 'package:test_task/screens/profile/widgets%20/saved_animation_overlay.dart';
import 'package:test_task/screens/settings/widgets/settings_form_card.dart';
import 'package:test_task/widgets/custom_button.dart';
import 'package:test_task/widgets/game_background.dart';


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with TickerProviderStateMixin {

  late bool _soundOn;
  late bool _vibrationOn;
  late bool _notificationOn;


  late AnimationController _popupAnimationController;
  late Animation<double> _scaleAnimation;
  late AnimationController _emojiAnimationController;
  late Animation<double> _emojiRotationAnimation;

  @override
  void initState() {
    super.initState();

    final initialState = context.read<SettingsCubit>().state;
    _soundOn = initialState.isSoundOn;
    _vibrationOn = initialState.isVibrationOn;
    _notificationOn = initialState.isNotificationOn;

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
      duration: const Duration(milliseconds: 50),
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
    _popupAnimationController.dispose();
    _emojiAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GameBackground(
      imagePath: 'assets/images/fire_wall1.png',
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
              child: BlocConsumer<SettingsCubit, SettingsState>(
                listenWhen: (previous, current) {
                  return previous.isLoading && !current.isLoading;
                },
                listener: (context, state) {
                  _popupAnimationController.forward().then((_) {
                    _emojiAnimationController.repeat(reverse: true);
                    Future.delayed(
                      const Duration(seconds: 1, milliseconds: 500),
                      () {
                        if (mounted) {
                          _popupAnimationController.reverse();
                          _emojiAnimationController.stop();
                        }
                      },
                    );
                  });
                },
                builder: (context, state) {
                  final localState = state.copyWith(
                    isSoundOn: _soundOn,
                    isVibrationOn: _vibrationOn,
                    isNotificationOn: _notificationOn,
                  );

                  return SettingsFormCard(
                    state: localState,
                    onSoundChanged: (value) {
                      setState(
                        () => _soundOn = value,
                      );
                    },
                    onVibrationChanged: (value) {
                      setState(() => _vibrationOn = value);
                    },
                    onNotificationChanged: (value) {
                      setState(() => _notificationOn = value);
                    },
                    onSave: () {
                      context.read<SettingsCubit>().saveSettings(
                        sound: _soundOn,
                        vibration: _vibrationOn,
                        notification: _notificationOn,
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
