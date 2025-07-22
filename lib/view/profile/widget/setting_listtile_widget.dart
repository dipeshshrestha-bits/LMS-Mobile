import 'package:flutter/material.dart';

class SettingListtileWidget extends StatelessWidget {
  final VoidCallback onPress;
  final String title;
  final Icon icon;
  final Color color;
  final bool isEndIcon;
  const SettingListtileWidget({
    super.key,
    required this.onPress,
    required this.title,
    required this.icon,
    required this.color,
    required this.isEndIcon,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onPress,
      leading: CircleAvatar(
        radius: 15,
        backgroundColor: Colors.transparent,
        child: icon,
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: color),
      ),


      trailing:
          isEndIcon
              ? Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: Colors.grey.withOpacity(0.2),
                ),
                child: const Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 18,
                  color: Colors.grey,
                ),
              )
              : null,
    );
  }
}
