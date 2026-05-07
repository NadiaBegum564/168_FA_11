import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F5),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xFF6A8EA0),
            padding: const EdgeInsets.only(top: 50, bottom: 28),
            child: Column(
              children: [
                const Text(
                  '⚙ Settings',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text('🧑', style: TextStyle(fontSize: 32)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Nadia Begum',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'CSE · 63rd Batch',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text('Edit Profile →'),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 4, bottom: 8),
                    child: Text(
                      'ACCOUNT',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _settingsTile(
                          icon: Icons.person_outline,
                          iconBg: const Color(0xFFDDE8FF),
                          iconColor: const Color(0xFF4A6CF7),
                          title: 'My Profile',
                          subtitle: 'View & edit your info',
                          showDivider: true,
                        ),
                        _settingsTile(
                          icon: Icons.remove_red_eye_outlined,
                          iconBg: const Color(0xFFFFE0E0),
                          iconColor: const Color(0xFFE53935),
                          title: 'Privacy',
                          subtitle: 'Manage permissions',
                          showDivider: true,
                        ),
                        _settingsTile(
                          icon: Icons.shield_outlined,
                          iconBg: const Color(0xFFD9F5E3),
                          iconColor: const Color(0xFF2E7D32),
                          title: 'Security',
                          subtitle: 'Password & 2FA',
                          showDivider: false,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.only(left: 4, bottom: 8),
                    child: Text(
                      'PREFERENCES',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _settingsTile(
                          icon: Icons.dark_mode_outlined,
                          iconBg: const Color(0xFFEDE7FF),
                          iconColor: const Color(0xFF5C35C9),
                          title: 'Dark Mode',
                          subtitle: '',
                          showDivider: true,
                          showArrow: false,
                        ),
                        _settingsTile(
                          icon: Icons.notifications_outlined,
                          iconBg: const Color(0xFFFFF3CD),
                          iconColor: const Color(0xFFF59E0B),
                          title: 'Notifications',
                          subtitle: '',
                          showDivider: true,
                          showArrow: false,
                        ),
                        _settingsTile(
                          icon: Icons.language,
                          iconBg: const Color(0xFFCCF2FF),
                          iconColor: const Color(0xFF0288D1),
                          title: 'Language',
                          subtitle: 'Bangla',
                          showDivider: false,
                          showArrow: false,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.logout, color: Colors.white),
                      label: const Text(
                        'Log Out',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD32F2F),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required bool showDivider,
    bool showArrow = true,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
          subtitle: subtitle.isNotEmpty
              ? Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                )
              : null,
          trailing: showArrow
              ? const Icon(Icons.chevron_right, color: Colors.grey)
              : null,
        ),
        if (showDivider) const Divider(height: 1, indent: 70, endIndent: 16),
      ],
    );
  }
}
