import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:pluto_app/ui/shared/colors.dart';
import 'terms_controller.dart';

class TermsView extends GetView<TermsController> {
  const TermsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.mainColor),
        ),
        title: const Text(
          'Terms & Conditions',
          style: TextStyle(color: AppColors.whiteColor),
        ),
      ),
      body: Obx(() {
        if (controller.status.value == LoadStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        } else if (controller.status.value == LoadStatus.error) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Failed to load document.',
                  style: TextStyle(color: AppColors.whiteColor),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: controller.retry,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        } else {
          return PDFView(
            fitPolicy: FitPolicy.BOTH,
            enableSwipe: true,
            autoSpacing: true,
            pageFling: true,
            pageSnap: true,
            filePath: controller.pdfPath.value,
          );
        }
      }),
    );
  }
}
