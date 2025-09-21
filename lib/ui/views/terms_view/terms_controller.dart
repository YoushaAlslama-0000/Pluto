import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as path;

enum LoadStatus { loading, success, error }

class TermsController extends GetxController {
  var pdfPath = ''.obs;
  var status = LoadStatus.loading.obs;

  @override
  void onInit() {
    super.onInit();
    loadPDF();
  }

  Future<void> loadPDF() async {
    status.value = LoadStatus.loading;
    try {
      Directory appDocDir = await getApplicationDocumentsDirectory();
      String filePath = path.join(appDocDir.path, 'terms.pdf');

      if (!(await File(filePath).exists())) {
        ByteData data = await rootBundle.load('assets/pdf/terms.pdf');
        List<int> bytes = data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        );
        await File(filePath).writeAsBytes(bytes);
      }
      pdfPath.value = filePath;
      status.value = LoadStatus.success;
    } catch (e) {
      status.value = LoadStatus.error;
      pdfPath.value = '';
      print('Error loading PDF: $e');
    }
  }

  void retry() {
    loadPDF();
  }
}
