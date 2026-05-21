import 'package:flutter/material.dart';

import '../models/template_type.dart';
import 'template_preview_card.dart';

class TemplateSelector extends StatelessWidget {
  final TemplateType selectedType;
  final ValueChanged<TemplateType> onSelected;

  const TemplateSelector({
    super.key,
    required this.selectedType,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final type = TemplateType.values[index];
          return TemplatePreviewCard(
            templateType: type,
            selected: selectedType == type,
            onTap: () => onSelected(type),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemCount: TemplateType.values.length,
      ),
    );
  }
}
