import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/core/services/auth_services.dart';
import 'package:lms_mobile/view/dashboard/dashboard.dart';
import 'package:lms_mobile/view/profile/blocked_screen.dart';
import 'package:lms_mobile/view/profile/change_password_screen.dart';
import 'package:lms_mobile/view/profile/widget/setting_listtile_widget.dart';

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

    // Initialize individual item animations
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

    _startAnimations();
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
    final authServices = AuthServices(); // Create instance of AuthServices
    await authServices.logOut(); // Use the logout method from AuthServices
    context.go('/login');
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
                icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                           CurvedDashboardScreen(),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        return SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(-1.0, 0.0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        );
                      },
                    ),
                  );
                },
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Text(
                      "Account Settings",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey[800],
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),

                  AnimatedBuilder(
                    animation: _itemAnimations[0],
                    builder: (context, child) {
                      final clampedValue = _itemAnimations[0].value.clamp(0.0, 1.0);
                      return Transform.translate(
                        offset: Offset(0, (1 - clampedValue) * 50),
                        child: Opacity(
                          opacity: clampedValue,
                          child: SettingListtileWidget(
                            onPress: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation, secondaryAnimation) =>
                                      const ChangePasswordScreen(),
                                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                    return SlideTransition(
                                      position: Tween<Offset>(
                                        begin: const Offset(1.0, 0.0),
                                        end: Offset.zero,
                                      ).animate(animation),
                                      child: child,
                                    );
                                  },
                                ),
                              );
                            },
                            title: "Change Password",
                            subtitle: "Update your account password",
                            icon: Icons.lock_outline,
                            iconColor: Colors.indigo.shade400,
                          ),
                        ),
                      );
                    },
                  ),

                  AnimatedBuilder(
                    animation: _itemAnimations[1],
                    builder: (context, child) {
                      final clampedValue = _itemAnimations[1].value.clamp(0.0, 1.0);
                      return Transform.translate(
                        offset: Offset(0, (1 - clampedValue) * 50),
                        child: Opacity(
                          opacity: clampedValue,
                          child: SettingListtileWidget(
                            onPress: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation, secondaryAnimation) =>
                                      const BlockedScreen(),
                                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                    return FadeTransition(opacity: animation, child: child);
                                  },
                                ),
                              );
                            },
                            title: "Blocked Accounts",
                            subtitle: "Manage blocked users",
                            icon: Icons.block_outlined,
                            iconColor: Colors.blue.shade500,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // Legal Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Text(
                      "Legal & Privacy",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey[800],
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),

                  AnimatedBuilder(
                    animation: _itemAnimations[2],
                    builder: (context, child) {
                      final clampedValue = _itemAnimations[2].value.clamp(0.0, 1.0);
                      return Transform.translate(
                        offset: Offset(0, (1 - clampedValue) * 50),
                        child: Opacity(
                          opacity: clampedValue,
                          child: SettingListtileWidget(
                            onPress: () {
                              // Handle Terms of Use
                            },
                            title: "Terms of Use",
                            subtitle: "Read our terms and conditions",
                            icon: Icons.description_outlined,
                            iconColor: Colors.indigo.shade600,
                          ),
                        ),
                      );
                    },
                  ),

                  AnimatedBuilder(
                    animation: _itemAnimations[3],
                    builder: (context, child) {
                      final clampedValue = _itemAnimations[3].value.clamp(0.0, 1.0);
                      return Transform.translate(
                        offset: Offset(0, (1 - clampedValue) * 50),
                        child: Opacity(
                          opacity: clampedValue,
                          child: SettingListtileWidget(
                            onPress: () {
                              // Handle Privacy Policy
                            },
                            title: "Privacy Policy",
                            subtitle: "Learn how we protect your data",
                            icon: Icons.privacy_tip_outlined,
                            iconColor: Colors.indigo.shade400,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // Danger Zone
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Text(
                      "Logout Zone",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.red[400],
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                 
                  AnimatedBuilder(
                    animation: _itemAnimations[4],
                    builder: (context, child) {
                      final clampedValue = _itemAnimations[4].value.clamp(0.0, 1.0);
                      return Transform.translate(
                        offset: Offset(0, (1 - clampedValue) * 50),
                        child: Opacity(
                          opacity: clampedValue,
                          child: SettingListtileWidget(
                            onPress: _handleLogout,
                            title: "Log Out",
                            subtitle: "Sign out of your account",
                            icon: Icons.logout,
                            iconColor: Colors.red,
                            isDangerous: true,
                          ),
                        ),
                      );
                    },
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
}