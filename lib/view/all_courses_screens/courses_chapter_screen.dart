import 'package:flutter/material.dart';
import 'package:lms_mobile/view/all_courses_screens/pdf_viewer_screen.dart';

class CoursesChapter extends StatelessWidget {
  final Map courses;
  const CoursesChapter({super.key, required this.courses});

  @override
  Widget build(BuildContext context) {
    List chapters = courses['chapters'];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "${courses['title']} Chapters",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),

      body: Column(
        children: [
          ListView.builder(
            itemCount: chapters.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(top: 8.0, right: 8, left: 8),
                child: Container(
                  height: 60,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    border: Border.all(width: 0.25, color: Colors.black),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    title: Text(chapters[index]['title']),
                    leading: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: CircleAvatar(
                        radius: 21,
                        child: Text("${index + 1}"),
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) =>
                                  PdfViewerScreen(pdf: chapters[index]['pdf']),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
          ),
        ],
      ),
    );
  }
}
