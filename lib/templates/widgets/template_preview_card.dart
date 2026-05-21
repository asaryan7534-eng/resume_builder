import 'package:flutter/material.dart';

import '../models/template_type.dart';

class TemplatePreviewCard extends StatelessWidget {
  final TemplateType templateType;
  final bool selected;
  final VoidCallback onTap;

  const TemplatePreviewCard({
    super.key,
    required this.templateType,
    required this.selected,
    required this.onTap,
  });

  Color get accentColor {
    switch (templateType) {
      case TemplateType.ats:
        return const Color(0xFF1F2937);
      case TemplateType.modern:
        return const Color(0xFF0F766E);
      case TemplateType.executive:
        return const Color(0xFF3F3F46);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 220,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? accentColor : Colors.grey.shade200,
            width: selected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: selected ? const Color.fromRGBO(0, 0, 0, 0.12) : const Color.fromRGBO(0, 0, 0, 0.06),
              blurRadius: selected ? 18 : 10,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 40,
              width: 72,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(height: 18),
            Text(templateType.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    )),
            const SizedBox(height: 8),
            Text(templateType.description,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                      height: 1.4,
                    )),
            const Spacer(),
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: accentColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(selected ? 'Selected' : 'Preview',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w600,
                        )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
