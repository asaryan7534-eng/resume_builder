import 'package:flutter/material.dart';

class SectionCard extends StatelessWidget {
  final String title;
  final List<String> items;
  final IconData icon;

  const SectionCard({
    super.key,
    required this.title,
    required this.items,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (items.isEmpty)
              Text('No entries yet.', style: Theme.of(context).textTheme.bodyMedium)
            else
              ...items.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('• $item', style: Theme.of(context).textTheme.bodyMedium),
                ),
              )
          ],
        ),
      ),
    );
  }
}
