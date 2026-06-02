// lib/features/profile/widgets/profile_header.dart

import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFFF9228), width: 2.5),
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/images/logodh.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const CircleAvatar(
                radius: 50,
                child: Icon(Icons.person, size: 50),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Nguyễn Văn Hưng',
          style: TextStyle(
            color: Color(0xFF130160),
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          '6451071029@st.utc2.edu.vn',
          style: TextStyle(fontSize: 13, color: Colors.grey),
        ),
      ],
    );
  }
}