import 'package:flutter/material.dart';

class AllCoursesWidget extends StatelessWidget {
  final VoidCallback onpress;
  final ImageProvider image;
  final String title;
  final Icon icon;
  final String subtitle;

  const AllCoursesWidget({
    super.key,
    required this.image,
    required this.title,
    required this.icon,
    required this.subtitle,
    required this.onpress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpress,
      child: Padding(
        padding: const EdgeInsets.only(left: 17, right: 17, top: 15),
        child: Container(
          height: 120,
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(
              image: image,
              colorFilter: ColorFilter.mode(
                Colors.black.withValues(alpha: 0.75),
                BlendMode.darken,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 80, top: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Center(
                  child: Row(
                    children: [
                      icon,
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
