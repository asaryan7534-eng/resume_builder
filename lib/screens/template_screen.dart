import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/resume_model.dart';
import '../services/storage_service.dart';
import '../widgets/resume_preview.dart';
import 'editor_screen.dart';
import 'preview_screen.dart';

class TemplateScreen extends StatelessWidget {
  const TemplateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Resumes'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Saved'),
              Tab(text: 'Templates'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _SavedResumesTab(),
            _TemplatesTab(),
          ],
        ),
      ),
    );
  }
}

class _SavedResumesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<ResumeStorageService>(
      builder: (context, storage, child) {
        if (!storage.isReady) {
          return const Center(child: CircularProgressIndicator());
        }

        final resumes = storage.resumes;
        if (resumes.isEmpty) {
          return const Center(child: Text('No saved resumes yet. Create one to start.'));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: resumes.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final resume = resumes[index];
            return Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                title: Text(resume.fullName.isEmpty ? 'Untitled Resume' : resume.fullName),
                subtitle: Text('${resume.template.title} · Updated ${resume.updatedAt.toLocal().toString().split('.').first}'),
                leading: CircleAvatar(child: Text(resume.template.title[0])),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    await storage.deleteResume(resume.id);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Resume deleted')));
                  },
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => PreviewScreen(resume: resume)),
                  );
                },
                onLongPress: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => EditorScreen(resume: resume)),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

class _TemplatesTab extends StatelessWidget {
  void _openTemplate(BuildContext context, ResumeTemplate template) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EditorScreen(resume: ResumeModel.empty(template))),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _templateCard(
          context,
          template: ResumeTemplate.modern,
          color: const Color(0xFF006C68),
        ),
        const SizedBox(height: 16),
        _templateCard(
          context,
          template: ResumeTemplate.classic,
          color: Colors.black87,
        ),
      ],
    );
  }

  Widget _templateCard(BuildContext context, {required ResumeTemplate template, required Color color}) {
    return InkWell(
      onTap: () => _openTemplate(context, template),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withOpacity(0.18)),
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 8,
              height: 56,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(template.title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(template.description, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}
