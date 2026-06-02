// lib/features/profile/screens/profile_screen.dart

import 'package:flutter/material.dart';
import '../../../controller/profile_controller.dart';
import '../widgets/profile_header.dart';
import '../widgets/update_button.dart';
import '../widgets/profile_menu_item.dart';
import '../widgets/profile_resume_item.dart';
import '../../about/widgets/about_me_card.dart';
import '../../about/widgets/skill_card.dart';
import '../../about/widgets/about_me_dialog.dart';
import '../../about/widgets/add_skill_dialog.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileController _controller = ProfileController();

  @override
  void initState() {
    super.initState();
    _controller.loadAll();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openAboutDialog(String title, String current, Function(String) onSave) async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => AboutMeDialog(title: title, initialValue: current),
    );
    if (result != null && result.isNotEmpty) await onSave(result);
  }

  Future<void> _openSkillDialog(String title, List<String> current, Function(List<String>) onSave) async {
    final result = await showDialog<List<String>>(
      context: context,
      builder: (_) => AddSkillDialog(title: title, initialItems: current),
    );
    if (result != null) await onSave(result);
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller;
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: InkWell(
                      onTap: () => Navigator.maybePop(context),
                      child: const Icon(Icons.arrow_back, size: 22, color: Color(0xFF130160)),
                    ),
                  ),
                  const Text('Profile',
                      style: TextStyle(color: Color(0xFF130160), fontSize: 18, fontWeight: FontWeight.w700)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const ProfileHeader(),
                    const SizedBox(height: 24),

                    // About me
                    c.showAbout
                        ? AboutMeCard(
                      title: 'About me',
                      iconUrl: 'assets/icons/About_Icon.svg',
                      content: c.about,
                      onEdit: () => _openAboutDialog('About me', c.about, c.saveAbout),
                      onHide: c.hideAbout,
                    )
                        : ProfileMenuItem(
                      title: 'About me',
                      iconUrl: 'assets/icons/About_Icon.svg',
                      onTap: c.toggleAbout,
                    ),

                    // Work experience
                    c.showWork
                        ? AboutMeCard(
                      title: 'Work experience',
                      iconUrl: 'assets/icons/work_exp_Icon.svg',
                      content: c.workExp,
                      onEdit: () => _openAboutDialog('Work experience', c.workExp, c.saveWorkExperience),
                      onHide: c.hideWork,
                    )
                        : ProfileMenuItem(
                      title: 'Work experience',
                      iconUrl: 'assets/icons/work_exp_Icon.svg',
                      onTap: c.toggleWork,
                    ),

                    // Education
                    c.showEducation
                        ? AboutMeCard(
                      title: 'Education',
                      iconUrl: 'assets/icons/Edu_Icon.svg',
                      content: c.education,
                      onEdit: () => _openAboutDialog('Education', c.education, c.saveEducation),
                      onHide: c.hideEducation,
                    )
                        : ProfileMenuItem(
                      title: 'Education',
                      iconUrl: 'assets/icons/Edu_Icon.svg',
                      onTap: c.toggleEducation,
                    ),

                    // Skill
                    c.showSkill
                        ? SkillCard(
                      title: 'Skill',
                      iconUrl: 'assets/icons/Skill_Icon.svg',
                      items: c.skills,
                      onEdit: () => _openSkillDialog('Add Skill', c.skills, c.saveSkills),
                      onHide: c.hideSkill,
                    )
                        : ProfileMenuItem(
                      title: 'Skill',
                      iconUrl: 'assets/icons/Skill_Icon.svg',
                      onTap: c.toggleSkill,
                    ),

                    // Language
                    c.showLanguage
                        ? SkillCard(
                      title: 'Language',
                      iconUrl: 'assets/icons/Language_Icon.svg',
                      items: c.languages,
                      onEdit: () => _openSkillDialog('Add Language', c.languages, c.saveLanguages),
                      onHide: c.hideLanguage,
                    )
                        : ProfileMenuItem(
                      title: 'Language',
                      iconUrl: 'assets/icons/Language_Icon.svg',
                      onTap: c.toggleLanguage,
                    ),

                    // Appreciation
                    c.showAppreciation
                        ? AboutMeCard(
                      title: 'Appreciation',
                      iconUrl: 'assets/icons/Appreciation_Icon.svg',
                      content: c.appreciation,
                      onEdit: () => _openAboutDialog('Appreciation', c.appreciation, c.saveAppreciation),
                      onHide: c.hideAppreciation,
                    )
                        : ProfileMenuItem(
                      title: 'Appreciation',
                      iconUrl: 'assets/icons/Appreciation_Icon.svg',
                      onTap: c.toggleAppreciation,
                    ),

                    ProfileResumeItem(
                      resume: c.resume,
                      onAdd: c.uploadResume,
                      onDelete: c.deleteResume,
                    ),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: UpdateButton(onPressed: c.loadAll),
            ),
          ],
        ),
      ),
    );
  }
}
