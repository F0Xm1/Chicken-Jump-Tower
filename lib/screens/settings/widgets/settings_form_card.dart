import 'package:flutter/material.dart';
import 'package:test_task/cubits/settings/settings_state.dart';

class SettingsFormCard extends StatelessWidget {
  const SettingsFormCard({
    required this.state,
    required this.onSave,
    required this.onSoundChanged,
    required this.onVibrationChanged,
    required this.onNotificationChanged,
    super.key,
  });

  final SettingsState state;
  final VoidCallback onSave;
  final ValueChanged<bool> onSoundChanged;
  final ValueChanged<bool> onVibrationChanged;
  final ValueChanged<bool> onNotificationChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF7A1E7B).withAlpha(200),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(75), width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'SETTINGS',
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 30),

          _buildSettingRow(
            title: 'SOUND',
            value: state.isSoundOn,
            onChanged: onSoundChanged,
          ),
          const SizedBox(height: 16),

          _buildSettingRow(
            title: 'NOTIFICATION',
            value: state.isNotificationOn,
            onChanged: onNotificationChanged,
          ),
          const SizedBox(height: 16),

          _buildSettingRow(
            title: 'VIBRATION',
            value: state.isVibrationOn,
            onChanged: onVibrationChanged,
          ),
          const SizedBox(height: 30),

          if (state.isLoading)
            const SizedBox(
              height: 60,
              child: Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            )
          else
            GestureDetector(
              onTap: onSave,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    'assets/images/rectangle.png',
                    width: 250,
                    fit: BoxFit.contain,
                  ),
                  const Text(
                    'SAVE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSettingRow({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.green,
            inactiveTrackColor: Colors.grey.shade700,
          ),
        ],
      ),
    );
  }
}
