
import 'package:flutter/material.dart';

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