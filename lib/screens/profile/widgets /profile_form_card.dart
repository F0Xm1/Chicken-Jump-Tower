import 'package:flutter/material.dart';
import 'package:test_task/cubits/profile/profile_state.dart';

class ProfileFormCard extends StatelessWidget {
  const ProfileFormCard({
    required this.state,
    required this.nameController,
    required this.avatarPath,
    required this.emailController,
    required this.onSave,
    super.key,

  });

  final ProfileState state;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final VoidCallback onSave;
  final String avatarPath;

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
            'PROFILE',
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 30),
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Image.asset(
                avatarPath,
                width: 130,
                fit: BoxFit.contain,
              ),
              const Positioned(
                bottom: 6,
                child: Icon(
                  Icons.edit_square,
                  weight: 100,
                  color: Colors.lightBlueAccent,
                  size: 26,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          _buildTextField(controller: nameController, hint: 'USERNAME'),
          const SizedBox(height: 16),
          _buildTextField(controller: emailController, hint: 'EMAIL'),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
  }) {
    return TextField(
      controller: controller,
      textAlign: TextAlign.center,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        filled: true,
        fillColor: const Color(0xFFE676D3),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        suffixIcon: const Padding(padding: EdgeInsets.only(right: 8)),
        suffixIconConstraints: const BoxConstraints(
          minWidth: 30,
          minHeight: 30,
        ),
      ),
    );
  }
}
