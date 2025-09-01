// This is the test ui and it doesn't reflect the real implemetation of the fetching pdf

import 'package:flutter/material.dart';
import 'package:lms_mobile/core/constant/app_color.dart';
import 'package:lms_mobile/model/pdf/pdf_model.dart';
import 'package:lms_mobile/repository/pdf/pdf_repo.dart';
import 'package:url_launcher/url_launcher.dart';

class PdfScreen extends StatefulWidget {
  const PdfScreen({super.key});

  @override
  _PdfScreenState createState() => _PdfScreenState();
}

class _PdfScreenState extends State<PdfScreen> {
  final String courseUrl = "https://lms.neptechpal.com.np/api/course/nasu-1st";
  final PdfRepository pdfRepository = PdfRepository();

  List<PdfItem> pdfs = [];
  bool loading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchPdfs();
  }

  Future<void> fetchPdfs() async {
    setState(() {
      loading = true;
      errorMessage = null;
    });

    try {
      final fetchedPdfs = await pdfRepository.fetchPdf(courseUrl);
      setState(() {
        pdfs = fetchedPdfs;
        loading = false;
      });

      if (pdfs.isEmpty) {
        setState(() {
          errorMessage = "No PDFs available";
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
        errorMessage = "Failed to load PDFs: $e";
      });
    }
  }

  Future<void> openPdf(String url) async {
    final uri = Uri.parse(url);

    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        if (!await launchUrl(uri, mode: LaunchMode.inAppWebView)) {
          setState(() {
            errorMessage = "Could not open PDF";
          });
        }
      }
    } catch (e) {
      setState(() {
        errorMessage = "Failed to launch PDF: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bodyColor,
      appBar: AppBar(
        backgroundColor: AppColor.bodyColor,
        title: const Text(
          "PDF Materials",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child:
            loading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: pdfs.length,
                        itemBuilder: (context, index) {
                          final pdf = pdfs[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            color: Colors.white,
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              leading: Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.picture_as_pdf,
                                  color: Colors.red,
                                  size: 40,
                                ), // PDF icon
                              ),
                              title: Text(
                                pdf.title ?? "Untitled PDF",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              subtitle: Text(
                                pdf.description ?? "No description",
                                style: const TextStyle(fontSize: 13),
                              ),
                              onTap: () {
                                if (pdf.filePath != null) {
                                  openPdf(pdf.filePath!);
                                }
                              },
                            ),
                          );
                        },
                      ),
                    ),
                    if (errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          errorMessage!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
      ),
    );
  }
}
