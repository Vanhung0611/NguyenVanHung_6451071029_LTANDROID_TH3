// lib/features/about/widgets/skill_card.dart

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SkillCard extends StatelessWidget {
  final String title;
  final String iconUrl;
  final List<String> items;
  final VoidCallback onEdit;
  final VoidCallback onHide;

  const SkillCard({
    super.key,
    required this.title,
    required this.iconUrl,
    required this.items,
    required this.onEdit,
    required this.onHide,
  });

  @override
  Widget build(BuildContext context) {
    final displayItems = items.take(5).toList();
    final extra = items.length - 5;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(iconUrl, width: 22, height: 22,
                  colorFilter: const ColorFilter.mode(Color(0xFFFF9228), BlendMode.srcIn)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF130160))),
              ),
              GestureDetector(
                onTap: onEdit,
                child: SvgPicture.asset('assets/icons/Edit_Icon.svg',
                    width: 20, height: 20,
                    colorFilter: const ColorFilter.mode(Color(0xFFFF9228), BlendMode.srcIn)),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: onHide,
                child: const Icon(Icons.remove, color: Color(0xFFFF9228), size: 20),
              ),
            ],
          ),
          const Divider(height: 20),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: [
              ...displayItems.map((item) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F6F6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(item, style: const TextStyle(fontSize: 12)),
              )),
              if (extra > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F6F6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('+$extra more', style: const TextStyle(fontSize: 12)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}