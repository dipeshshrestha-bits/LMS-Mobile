import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/curveddashboard/curved_dashboard_screen.dart';
import 'package:lms_mobile/utils/auth_utils.dart';
import 'package:lms_mobile/view/profile/blocked_screen.dart';
import 'package:lms_mobile/view/profile/change_password_screen.dart';

class SettingListtileWidget extends StatefulWidget {
  final VoidCallback onPress;
  final String title;
  final String? subtitle;
  final IconData icon;
  final Color iconColor;
  final Color? backgroundColor;
  final bool isEndIcon;
  final bool isDangerous;
  final Widget? customTrailing;

  const SettingListtileWidget({
    super.key,
    required this.onPress,
    required this.title,
    this.subtitle,
    required this.icon,
    required this.iconColor,
    this.backgroundColor,
    this.isEndIcon = true,
    this.isDangerous = false,
    this.customTrailing,
  });

  @override
  State<SettingListtileWidget> createState() => _SettingListtileWidgetState();
}

class _SettingListtileWidgetState extends State<SettingListtileWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  // ignore: unused_field
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.08),
                blurRadius: 10,
                offset: Offset(0, 4),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onPress,
              onTapDown: (_) {
                setState(() => _isPressed = true);
                _animationController.forward();
              },
              onTapUp: (_) {
                setState(() => _isPressed = false);
                _animationController.reverse();
              },
              onTapCancel: () {
                setState(() => _isPressed = false);
                _animationController.reverse();
              },
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Icon Container
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: widget.backgroundColor ?? 
                               (widget.isDangerous 
                                 ? Colors.red.withOpacity(0.1)
                                 : widget.iconColor.withOpacity(0.1)),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: widget.isDangerous 
                            ? Colors.red.withOpacity(0.2)
                            : widget.iconColor.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        widget.icon,
                        color: widget.isDangerous ? Colors.red[400] : widget.iconColor,
                        size: 22,
                      ),
                    ),
                    
                    SizedBox(width: 16),
                    
                    // Title and Subtitle
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: widget.isDangerous ? Colors.red[400] : Colors.grey[800],
                              letterSpacing: 0.2,
                            ),
                          ),
                          if (widget.subtitle != null) ...[
                            SizedBox(height: 4),
                            Text(
                              widget.subtitle!,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    
                    // Trailing Widget
                    if (widget.customTrailing != null)
                      widget.customTrailing!
                    else if (widget.isEndIcon)
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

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
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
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
    await Future.delayed(Duration(milliseconds: 200));
    _slideController.forward();
    
    for (int i = 0; i < _itemControllers.length; i++) {
      await Future.delayed(Duration(milliseconds: 100));
      _itemControllers[i].forward();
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

  void _showDeleteDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          contentPadding: EdgeInsets.all(24),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.red[400],
                  size: 32,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Logout Account",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              SizedBox(height: 12),
              Text(
                "Are you sure you want to logout your account? ",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: BorderSide(color: Colors.grey[300]!),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  // Expanded(
                  //   child: ElevatedButton(
                  //     onPressed: () {
                  //       Navigator.of(context).pop();
                  //       _showDeleteSuccessSnackBar();
                  //     },
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: Colors.red[400],
                  //       padding: EdgeInsets.symmetric(vertical: 12),
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(12),
                  //       ),
                  //       elevation: 0,
                  //     ),
                  //     child: Text(
                  //       "Delete",
                  //       style: TextStyle(
                  //         color: Colors.white,
                  //         fontWeight: FontWeight.w600,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // void _showDeleteSuccessSnackBar() {
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Row(
  //         children: [
  //           Icon(Icons.check_circle, color: Colors.white),
  //           SizedBox(width: 12),
  //           Text(
  //             'Account deletion initiated',
  //             style: TextStyle(fontWeight: FontWeight.w500),
  //           ),
  //         ],
  //       ),
  //       backgroundColor: Colors.red[400],
  //       behavior: SnackBarBehavior.floating,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(12),
  //       ),
  //       margin: EdgeInsets.all(16),
  //       duration: Duration(seconds: 3),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          // Modern App Bar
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
              title: Text(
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
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: IconButton(
                icon: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          CurvedDashboardScreen(),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        return SlideTransition(
                          position: Tween<Offset>(
                            begin: Offset(-1.0, 0.0),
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

          // Settings Content
          SliverToBoxAdapter(
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  
                  // Account Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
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

                  AnimationBuilder(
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
                                      ChangePasswordScreen(),
                                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                    return SlideTransition(
                                      position: Tween<Offset>(
                                        begin: Offset(1.0, 0.0),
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

                  AnimationBuilder(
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
                                      BlockedScreen(),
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

                  SizedBox(height: 20),

                  // Legal Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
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

                  AnimationBuilder(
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

                  AnimationBuilder(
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

                  SizedBox(height: 20),

                  // Danger Zone
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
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
                 
                 
                 AnimationBuilder(
  animation: _itemAnimations[4],
  builder: (context, child) {
    final clampedValue = _itemAnimations[4].value.clamp(0.0, 1.0);
    return Transform.translate(
      offset: Offset(0, (1 - clampedValue) * 50),
      child: Opacity(
        opacity: clampedValue,
        child: SettingListtileWidget(
          onPress: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text("Logout"),
                content: Text("Are you sure you want to logout?"),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close dialog
                    },
                    child: Text("Cancel"),
                  ),
                  TextButton(
                    onPressed: () async {
                      Navigator.of(context).pop(); // Close dialog
                      await AuthUtils.LogOut(); // Clear token
                      Navigator.pushReplacementNamed(context, '/login'); // Redirect
                    },
                    child: Text(
                      "Logout",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            );
          },
          title: "LogOut Account",
          subtitle: "Your account has been logouted",
          icon: Icons.delete_outline,
          iconColor: Colors.red,
          isDangerous: true,
        ),
      ),
    );
  },
),


                  SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Helper widget for animations
class AnimationBuilder extends StatelessWidget {
  final Animation<double> animation;
  final Widget Function(BuildContext, Widget?) builder;

  const AnimationBuilder({
    Key? key,
    required this.animation,
    required this.builder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: builder,
    );
  }
}