// import 'package:flutter/material.dart';

// class ProfileListTileWidget extends StatelessWidget {
//   final VoidCallback onPress;
//   final String title;
//   final Icon icon;
//   final Color color;
//   final bool isEndIcon;

//   const ProfileListTileWidget({
//     super.key,
//     required this.onPress,
//     required this.title,
//     required this.icon,
//     required this.color,
//     this.isEndIcon = true,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       onTap: onPress,
//       contentPadding: const EdgeInsets.symmetric(horizontal: 20),
//       leading: Container(
//         width: 40,
//         height: 40,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(100),
//           color: color.withOpacity(0.2),
//         ),
//         child: icon,
//       ),
//       title: Text(
//         title,
//         style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: color),
//       ),
//       trailing:
//           isEndIcon
//               ? Container(
//                 height: 40,
//                 width: 40,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(100),
//                   color: Colors.grey.withOpacity(0.2),
//                 ),
//                 child: const Icon(
//                   Icons.arrow_forward_ios_outlined,
//                   size: 18,
//                   color: Colors.grey,
//                 ),
//               )
//               : null,
//     );
//   }
// }
