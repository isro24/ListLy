import 'dart:convert';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ExportService {
  static String _createTimestampedFilename(String prefix, String extension) {
    final now = DateTime.now();
    final timestamp =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}_${now.hour.toString().padLeft(2, '0')}-${now.minute.toString().padLeft(2, '0')}";
    return '${prefix}_$timestamp.$extension';
  }

  static Future<String?> exportToJson(Map<String, dynamic> data) async {
    try {
      final jsonString = jsonEncode(data);
      final bytes = Uint8List.fromList(utf8.encode(jsonString));
      final fileName = _createTimestampedFilename('listly_backup', 'json');

      return await FileSaver.instance.saveFile(
        name: fileName,
        bytes: bytes,
        fileExtension: "json", 
        mimeType: MimeType.json,
      );
    } catch (e, s) {
      debugPrint('JSON export error: $e\n$s');
      return null;
    }
  }

  static Future<bool> exportToPdf(List<Map<String, dynamic>> items) async {
    try {
      final pdf = pw.Document();

      const itemsPerPage = 15;
      for (var i = 0; i < items.length; i += itemsPerPage) {
        final pageItems = items.skip(i).take(itemsPerPage).toList();
        pdf.addPage(_buildPdfPage(pageItems, pageNum: (i ~/ itemsPerPage) + 1));
      }

      final bytes = await pdf.save();
      final fileName = _createTimestampedFilename('listly_export', 'pdf');

      await FileSaver.instance.saveFile(
        name: fileName,
        bytes: bytes,
        fileExtension: "pdf", 
        mimeType: MimeType.pdf,
      );
      return true;
    } catch (e, s) {
      debugPrint('PDF export error: $e\n$s');
      return false;
    }
  }

  static pw.Page _buildPdfPage(List<Map<String, dynamic>> items, {required int pageNum}) {
    return pw.Page(
      pageFormat: PdfPageFormat.a4.landscape,
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('ListLy Data Export - Page $pageNum', style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold, color: PdfColors.blueGrey800)),
            pw.SizedBox(height: 20),
            _buildPdfTable(items),
          ],
        );
      },
    );
  }

  static pw.Table _buildPdfTable(List<Map<String, dynamic>> items) {
    final headers = ['Title', 'Type', 'Genres', 'Status', 'Rating', 'Progress'];

    return pw.TableHelper.fromTextArray(
      border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.white, fontSize: 10),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey600),
      cellStyle: const pw.TextStyle(fontSize: 9),
      cellAlignments: {
        0: pw.Alignment.centerLeft,
        1: pw.Alignment.center,
        2: pw.Alignment.centerLeft,
        3: pw.Alignment.center,
        4: pw.Alignment.centerRight,
        5: pw.Alignment.centerRight,
      },
      columnWidths: {
        0: const pw.FlexColumnWidth(3),
        1: const pw.FlexColumnWidth(1.5),
        2: const pw.FlexColumnWidth(2.5),
        3: const pw.FlexColumnWidth(1.5),
        4: const pw.FlexColumnWidth(1),
        5: const pw.FlexColumnWidth(1.5),
      },
      headerHeight: 25,
      data: <List<String>>[
        headers,
        ...items.map((item) => [
              item['title']?.toString() ?? '-',
              item['type']?.toString() ?? '-',
              item['genres']?.toString() ?? '-',
              item['statusOriginal']?.toString() ?? '-',
              item['rating']?.toString() ?? '-',
              '${item['lastProgress']} ${item['progressType']}',
            ]),
      ],
    );
  }
}