import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../main.dart';
import '../utils/glass_style.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final List<Map<String, dynamic>> badges = const [
    {'id': 1, 'name': '7 Day Streak', 'icon': LucideIcons.flame, 'earned': true, 'color': Color(0xFF5A67D8)},
    {'id': 2, 'name': 'Green Warrior', 'icon': LucideIcons.leaf, 'earned': true, 'color': Color(0xFF48BB78)},
    {'id': 3, 'name': 'Protein Pro', 'icon': LucideIcons.award, 'earned': true, 'color': Color(0xFFA0AEC0)},
    {'id': 4, 'name': '30 Day Challenge', 'icon': LucideIcons.trophy, 'earned': false, 'color': Color(0xFF718096)},
    {'id': 5, 'name': 'Mindful Eater', 'icon': LucideIcons.sparkles, 'earned': true, 'color': Color(0xFF2F855A)},
    {'id': 6, 'name': 'Community Star', 'icon': LucideIcons.award, 'earned': false, 'color': Color(0xFF718096)},
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserDataProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 1. Ambient Background
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: GlassStyle.ambientBackgroundDecoration(),
          ),
          
          // 2. Animated Blobs
          GlassStyle.buildAmbientBlobs(context),
          
          // 3. Content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeader(context),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildProfileCard(provider),
                        const SizedBox(height: 24),
                        _buildAppFeatures(provider),
                        const SizedBox(height: 24),
                        _buildConnectedApps(),
                        const SizedBox(height: 24),
                        _buildBadgesSection(),
                        const SizedBox(height: 24),
                        _buildAccountOptions(provider, context),
                        const SizedBox(height: 24),
                        _buildLogoutButton(context),
                        const SizedBox(height: 24),
                        Center(
                          child: Text(
                            'Nuvion v1.0.0 • Made with 💚 in India', 
                            style: TextStyle(
                              color: GlassStyle.textLightColor.withValues(alpha: 0.7), 
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(height: 48),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.arrowLeft, color: GlassStyle.textColor),
            ),
          ),
          const Spacer(),
          const Text(
            'Profile',
            style: TextStyle(
              color: GlassStyle.textColor, 
              fontSize: 22, 
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/settings'),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.settings, color: GlassStyle.textColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(UserDataProvider provider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: GlassStyle.glassCardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [GlassStyle.primaryGreen, GlassStyle.secondaryIndigo],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: GlassStyle.primaryGreen.withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    provider.name.isNotEmpty ? provider.name[0].toUpperCase() : 'U', 
                    style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      provider.name.isNotEmpty ? provider.name : 'User Name', 
                      style: const TextStyle(
                        fontSize: 22, 
                        fontWeight: FontWeight.bold,
                        color: GlassStyle.textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${provider.age} years • ${provider.gender}', 
                      style: const TextStyle(color: GlassStyle.textLightColor, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: GlassStyle.primaryGreen.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Edit Profile', 
                              style: TextStyle(
                                color: GlassStyle.primaryGreen, 
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(LucideIcons.chevronRight, color: GlassStyle.primaryGreen, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(color: Colors.black12),
          const SizedBox(height: 24),
          const Align(
            alignment: Alignment.centerLeft, 
            child: Text(
              'Fitness Goals Summary', 
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: GlassStyle.textColor),
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 2.0,
            children: [
              _buildSummaryItem('Current Weight', '70.8 kg', null),
              _buildSummaryItem('Goal Weight', provider.goal.isNotEmpty ? provider.goal : '68 kg', GlassStyle.primaryGreen),
              _buildSummaryItem('Daily Goal', '${provider.calorieGoal} kcal', GlassStyle.secondaryIndigo),
              _buildSummaryItem('Current Streak', '35 days', const Color(0xFFF6AD55), icon: LucideIcons.flame),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: GlassStyle.primaryGreen.withValues(alpha: 0.1), 
              borderRadius: BorderRadius.circular(16), 
              border: Border.all(color: GlassStyle.primaryGreen.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                const Icon(LucideIcons.target, color: GlassStyle.primaryGreen, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${provider.goal} weight • ${provider.dietType} • ${provider.region}', 
                    style: const TextStyle(fontSize: 13, color: GlassStyle.primaryGreen, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, Color? valueColor, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.4), 
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(color: GlassStyle.textLightColor, fontSize: 11)),
          const SizedBox(height: 6),
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: valueColor, size: 16),
                const SizedBox(width: 4),
              ],
              Text(
                value, 
                style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  color: valueColor ?? GlassStyle.textColor, 
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppFeatures(UserDataProvider provider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: GlassStyle.glassCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('App Features', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: GlassStyle.textColor)),
          const SizedBox(height: 20),
          _buildFeatureRow('Voice Mode', 'Log meals by speaking', LucideIcons.mic, GlassStyle.primaryGreen, true, (val) {}),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(color: Colors.black12),
          ),
          _buildFeatureRow('Festival Alerts', 'Mindful eating tips', LucideIcons.sparkles, GlassStyle.secondaryIndigo, provider.festivalMode, (val) => provider.setFestivalMode(val)),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(String title, String subtitle, IconData icon, Color color, bool value, Function(bool) onChanged) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15), 
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: GlassStyle.textColor)),
              const SizedBox(height: 2),
              Text(subtitle, style: const TextStyle(color: GlassStyle.textLightColor, fontSize: 12)),
            ],
          ),
        ),
        Switch(
          value: value, 
          onChanged: onChanged, 
          activeThumbColor: Colors.white,
          activeTrackColor: GlassStyle.primaryGreen,
        ),
      ],
    );
  }

  Widget _buildConnectedApps() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: GlassStyle.glassCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Connected Apps', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: GlassStyle.textColor)),
          const SizedBox(height: 20),
          _buildConnectedAppRow('Google Fit', 'Connected', const Color(0xFF4285F4), true),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(color: Colors.black12),
          ),
          _buildConnectedAppRow('Apple Health', 'Not connected', const Color(0xFFFF3B30), false),
        ],
      ),
    );
  }

  Widget _buildConnectedAppRow(String name, String status, Color color, bool connected) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
          child: Icon(LucideIcons.activity, color: color, size: 22),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: GlassStyle.textColor)),
              const SizedBox(height: 4),
              Row(
                children: [
                  Container(
                    width: 8, 
                    height: 8, 
                    decoration: BoxDecoration(
                      color: connected ? GlassStyle.primaryGreen : Colors.grey, 
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    status, 
                    style: TextStyle(
                      color: connected ? GlassStyle.primaryGreen : Colors.grey, 
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Icon(LucideIcons.chevronRight, color: GlassStyle.textLightColor, size: 20),
      ],
    );
  }

  Widget _buildBadgesSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: GlassStyle.glassCardDecoration(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Your Badges', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: GlassStyle.textColor)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: GlassStyle.primaryGreen.withValues(alpha: 0.15), 
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(LucideIcons.trophy, color: GlassStyle.primaryGreen, size: 14),
                    SizedBox(width: 6),
                    Text(
                      '4 / 6', 
                      style: TextStyle(color: GlassStyle.primaryGreen, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, 
              mainAxisSpacing: 16, 
              crossAxisSpacing: 16, 
              childAspectRatio: 0.8,
            ),
            itemCount: badges.length,
            itemBuilder: (context, index) {
              final badge = badges[index];
              final earned = badge['earned'] as bool;
              final color = badge['color'] as Color;
              return Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: earned 
                          ? LinearGradient(colors: [color.withValues(alpha: 0.7), color], begin: Alignment.topLeft, end: Alignment.bottomRight)
                          : LinearGradient(colors: [Colors.black.withValues(alpha: 0.05), Colors.black.withValues(alpha: 0.1)]),
                      shape: BoxShape.circle, 
                      boxShadow: earned ? [
                        BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 6))
                      ] : [],
                    ),
                    child: Icon(badge['icon'] as IconData, color: earned ? Colors.white : Colors.black26, size: 30),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    badge['name'] as String, 
                    textAlign: TextAlign.center, 
                    style: TextStyle(
                      fontSize: 11, 
                      fontWeight: earned ? FontWeight.bold : FontWeight.normal,
                      color: earned ? GlassStyle.textColor : GlassStyle.textLightColor,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAccountOptions(UserDataProvider provider, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: GlassStyle.glassCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Account', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: GlassStyle.textColor)),
          const SizedBox(height: 16),
          _buildOptionRow('Language', provider.language, LucideIcons.globe),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(color: Colors.black12),
          ),
          _buildOptionRow('Privacy Policy', null, LucideIcons.shieldCheck),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(color: Colors.black12),
          ),
          _buildOptionRow('Help & Support', null, LucideIcons.helpCircle),
        ],
      ),
    );
  }

  Widget _buildOptionRow(String label, String? value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: GlassStyle.textLightColor),
        const SizedBox(width: 16),
        Text(label, style: const TextStyle(fontSize: 16, color: GlassStyle.textColor, fontWeight: FontWeight.w500)),
        const Spacer(),
        Row(
          children: [
            if (value != null) 
              Text(value, style: const TextStyle(color: GlassStyle.textLightColor, fontSize: 14)),
            const SizedBox(width: 8),
            const Icon(LucideIcons.chevronRight, color: GlassStyle.textLightColor, size: 18),
          ],
        ),
      ],
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushReplacementNamed(context, '/signup'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.redAccent.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(LucideIcons.logOut, color: Colors.redAccent, size: 20),
            SizedBox(width: 8),
            Text(
              'Sign Out', 
              style: TextStyle(
                color: Colors.redAccent, 
                fontWeight: FontWeight.bold, 
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
