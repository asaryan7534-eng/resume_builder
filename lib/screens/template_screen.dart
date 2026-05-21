import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/resume_model.dart';
import '../services/storage_service.dart';
import '../templates/models/template_type.dart';
import '../templates/template_factory.dart';
import '../templates/widgets/template_selector.dart';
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
          separatorBuilder: (context, index) => const SizedBox(height: 12),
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
                    final messenger = ScaffoldMessenger.of(context);
                    await storage.deleteResume(resume.id);
                    messenger.showSnackBar(const SnackBar(content: Text('Resume deleted')));
                  },
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PreviewScreen(resume: resume)),
                  );
                },
                onLongPress: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditorScreen(resume: resume)),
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

class _TemplatesTab extends StatefulWidget {
  const _TemplatesTab();

  @override
  State<_TemplatesTab> createState() => _TemplatesTabState();
}

class _TemplatesTabState extends State<_TemplatesTab> {
  TemplateType _selectedType = TemplateType.modern;

  ResumeModel get _previewResume {
    return ResumeModel(
      id: 'preview',
      fullName: 'Alex Thompson',
      phone: '+1 555 123 4567',
      email: 'alex.thompson@example.com',
      address: 'New York, NY',
      education: ['B.Sc. in Marketing, University of Michigan', 'Certified Project Manager, 2023'],
      experience: ['Senior Product Manager at Vertex Solutions', 'Growth Strategist at Bright Labs'],
      skills: ['Leadership', 'Strategic Planning', 'Presentation', 'Data-driven decisions'],
      template: _selectedType,
      updatedAt: DateTime.now(),
    );
  }

  void _openTemplate(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditorScreen(resume: ResumeModel.empty(_selectedType))),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text('Choose a professional resume layout', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 14),
        TemplateSelector(
          selectedType: _selectedType,
          onSelected: (type) => setState(() {
            _selectedType = type;
          }),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: getTemplatePreview(_selectedType, _previewResume),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: () => _openTemplate(context),
            icon: const Icon(Icons.edit),
            label: Text('Start with ${_selectedType.title} Template'),
            style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(56)),
          ),
        ),
      ],
    );
  }
}
