import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/resume_model.dart';
import '../services/storage_service.dart';
import '../templates/models/template_type.dart';
import '../widgets/custom_textfield.dart';
import 'preview_screen.dart';

class EditorScreen extends StatefulWidget {
  final ResumeModel resume;

  const EditorScreen({super.key, required this.resume});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  late List<TextEditingController> _educationControllers;
  late List<TextEditingController> _experienceControllers;
  late List<TextEditingController> _skillControllers;
  late TemplateType _selectedTemplate;

  @override
  void initState() {
    super.initState();
    _selectedTemplate = widget.resume.template;
    _fullNameController = TextEditingController(text: widget.resume.fullName);
    _emailController = TextEditingController(text: widget.resume.email);
    _phoneController = TextEditingController(text: widget.resume.phone);
    _addressController = TextEditingController(text: widget.resume.address);
    _educationControllers = widget.resume.education
        .map((value) => TextEditingController(text: value))
        .toList();
    _experienceControllers = widget.resume.experience
        .map((value) => TextEditingController(text: value))
        .toList();
    _skillControllers = widget.resume.skills
        .map((value) => TextEditingController(text: value))
        .toList();
    _ensureMinimumLists();
  }

  void _ensureMinimumLists() {
    if (_educationControllers.isEmpty) {
      _educationControllers.add(TextEditingController());
    }
    if (_experienceControllers.isEmpty) {
      _experienceControllers.add(TextEditingController());
    }
    if (_skillControllers.isEmpty) {
      _skillControllers.add(TextEditingController());
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    for (final controller in _educationControllers) {
      controller.dispose();
    }
    for (final controller in _experienceControllers) {
      controller.dispose();
    }
    for (final controller in _skillControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addField(List<TextEditingController> controllers) {
    setState(() {
      controllers.add(TextEditingController());
    });
  }

  void _removeField(List<TextEditingController> controllers, int index) {
    setState(() {
      if (controllers.length > 1) {
        controllers[index].dispose();
        controllers.removeAt(index);
      }
    });
  }

  bool _isValidEmail(String value) {
    return value.contains('@') && value.contains('.');
  }

  void _saveResume() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final resume = widget.resume.copyWith(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      address: _addressController.text.trim(),
      education: _educationControllers
          .map((controller) => controller.text.trim())
          .where((value) => value.isNotEmpty)
          .toList(),
      experience: _experienceControllers
          .map((controller) => controller.text.trim())
          .where((value) => value.isNotEmpty)
          .toList(),
      skills: _skillControllers
          .map((controller) => controller.text.trim())
          .where((value) => value.isNotEmpty)
          .toList(),
      template: _selectedTemplate,
      updatedAt: DateTime.now(),
    );

    final storage = Provider.of<ResumeStorageService>(context, listen: false);
    storage.saveResume(resume);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => PreviewScreen(resume: resume)),
    );
  }

  Widget _buildListSection({
    required String title,
    required List<TextEditingController> controllers,
    required VoidCallback onAdd,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const Spacer(),
            TextButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...controllers.asMap().entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: entry.value,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Fill this field or remove it';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: 'Enter ${title.toLowerCase()} item',
                          border: const OutlineInputBorder(),
                          filled: true,
                          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (controllers.length > 1)
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _removeField(controllers, entry.key),
                      ),
                  ],
                ),
              ),
            ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editor'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Resume details', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 18),
                CustomTextField(
                  label: 'Full Name',
                  hint: 'Enter your full name',
                  controller: _fullNameController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your full name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Email',
                  hint: 'Enter your email address',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!_isValidEmail(value.trim())) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Phone',
                  hint: 'Enter your phone number',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Address',
                  hint: 'Enter your address',
                  controller: _addressController,
                  maxLines: 2,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Text('Template', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Row(
                  children: TemplateType.values.map((template) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(template.title),
                          selected: _selectedTemplate == template,
                          onSelected: (_) {
                            setState(() {
                              _selectedTemplate = template;
                            });
                          },
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),
                _buildListSection(
                  title: 'Education',
                  controllers: _educationControllers,
                  onAdd: () => _addField(_educationControllers),
                ),
                const SizedBox(height: 20),
                _buildListSection(
                  title: 'Experience',
                  controllers: _experienceControllers,
                  onAdd: () => _addField(_experienceControllers),
                ),
                const SizedBox(height: 20),
                _buildListSection(
                  title: 'Skills',
                  controllers: _skillControllers,
                  onAdd: () => _addField(_skillControllers),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: _saveResume,
                  icon: const Icon(Icons.visibility_outlined),
                  label: const Text('Preview Resume'),
                  style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
