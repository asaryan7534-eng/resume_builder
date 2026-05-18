import 'package:flutter/material.dart';

import '../models/resume_model.dart';
import '../services/pdf_service.dart';
import '../widgets/resume_preview.dart';

class PreviewScreen extends StatefulWidget {
  final ResumeModel resume;

  const PreviewScreen({super.key, required this.resume});

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  final PdfService _pdfService = PdfService();
  bool _isExporting = false;

  Future<void> _exportPdf() async {
    setState(() {
      _isExporting = true;
    });
    try {
      final path = await _pdfService.createResumePdf(widget.resume);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PDF saved to $path')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error exporting PDF: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isExporting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preview'),
      ),
      body: Column(
        children: [
          Expanded(child: ResumePreview(resume: widget.resume)),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton.icon(
              onPressed: _isExporting ? null : _exportPdf,
              icon: _isExporting ? const CircularProgressIndicator(strokeWidth: 2, color: Colors.white) : const Icon(Icons.picture_as_pdf),
              label: Text(_isExporting ? 'Exporting...' : 'Export PDF'),
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            ),
          ),
        ],
      ),
    );
  }
}
