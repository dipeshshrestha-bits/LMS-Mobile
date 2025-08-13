import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/core/services/auth_services.dart';
import 'package:lms_mobile/view/profile/widget/setting_listtile_widget.dart';
import 'package:lms_mobile/view_model/auth_view_model.dart';
import 'package:provider/provider.dart';


class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  late List<AnimationController> _itemControllers;
  late List<Animation<double>> _itemAnimations;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _startAnimations();
  }

  void _initAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
    );

    _itemControllers = List.generate(5, (index) => 
      AnimationController(
        duration: Duration(milliseconds: 600 + (index * 100)),
        vsync: this,
      )
    );
    
    _itemAnimations = _itemControllers.map((controller) => 
      Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Curves.elasticOut),
      )
    ).toList();
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _slideController.forward();
    
    for (int i = 0; i < _itemControllers.length; i++) {
      await Future.delayed(const Duration(milliseconds: 100));
      _itemControllers[i].forward();
    }
  }

  Future<void> _handleLogout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(
              "Logout",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    ) ?? false;

    if (shouldLogout && mounted) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      try {
        await authProvider.logout(authProvider);
        if (mounted) {
          // Use extra parameter to prevent redirect loops
          context.go('/login', extra: 'fromLogout');
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Logout failed: ${e.toString()}')),
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    for (var controller in _itemControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.indigo.shade400,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.indigo.shade400,
                      Colors.blue.shade500,
                    ],
                  ),
                ),
              ),
              title: const Text(
                "Settings",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                ),
              ),
              centerTitle: true,
            ),
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, 
                  color: Colors.white, 
                  size: 18,
                ),
                onPressed: () => context.go('/dashboard'),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  
                  // Account Section
                  _buildSectionHeader("Account Settings"),
                  _buildAnimatedSettingItem(
                    index: 0,
                    title: "Change Password",
                    subtitle: "Update your account password",
                    icon: Icons.lock_outline,
                    iconColor: Colors.indigo.shade400,
                    onTap: () => context.push('/dashboard/profile/change-password'),
                  ),
                  _buildAnimatedSettingItem(
                    index: 1,
                    title: "Blocked Accounts",
                    subtitle: "Manage blocked users",
                    icon: Icons.block_outlined,
                    iconColor: Colors.blue.shade500,
                    onTap: () => context.push('/dashboard/profile/blocked'),
                  ),

                  const SizedBox(height: 20),

                  // Legal Section
                  _buildSectionHeader("Legal & Privacy"),
                  _buildAnimatedSettingItem(
                    index: 2,
                    title: "Terms of Use",
                    subtitle: "Read our terms and conditions",
                    icon: Icons.description_outlined,
                    iconColor: Colors.indigo.shade600,
                    onTap: () {}, // Add your navigation here
                  ),
                  _buildAnimatedSettingItem(
                    index: 3,
                    title: "Privacy Policy",
                    subtitle: "Learn how we protect your data",
                    icon: Icons.privacy_tip_outlined,
                    iconColor: Colors.indigo.shade400,
                    onTap: () {}, // Add your navigation here
                  ),

                  const SizedBox(height: 20),

                  // Logout Zone
                  _buildSectionHeader("Logout Zone", isDangerZone: true),
                  _buildAnimatedSettingItem(
                    index: 4,
                    title: "Log Out",
                    subtitle: "Sign out of your account",
                    icon: Icons.logout,
                    iconColor: Colors.red,
                    isDangerous: true,
                    onTap: _handleLogout,
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {bool isDangerZone = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: isDangerZone ? Colors.red[400] : Colors.grey[800],
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget _buildAnimatedSettingItem({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    bool isDangerous = false,
    required VoidCallback onTap,
  }) {
    return AnimatedBuilder(
      animation: _itemAnimations[index],
      builder: (context, child) {
        final clampedValue = _itemAnimations[index].value.clamp(0.0, 1.0);
        return Transform.translate(
          offset: Offset(0, (1 - clampedValue) * 50),
          child: Opacity(
            opacity: clampedValue,
            child: SettingListtileWidget(
              onPress: onTap,
              title: title,
              subtitle: subtitle,
              icon: icon,
              iconColor: iconColor,
              isDangerous: isDangerous,
            ),
          ),
        );
      },
    );
  }
}