// dart
// Archivo: `lib/widgets/idea_tile.dart`
import 'package:flutter/material.dart';
import '../models/idea.dart';

class IdeaTile extends StatelessWidget {
  final Idea idea;
  final VoidCallback? onTap;
  final ValueChanged<DateTime?>? onTimeCheckedChanged;

  const IdeaTile({
    Key? key,
    required this.idea,
    this.onTap,
    this.onTimeCheckedChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: SizedBox(
          width: 40,
          height: 40,
          child: Center(
            child: Checkbox(
              value: idea.timeChecked != null,
              onChanged: (checked) {
                final newTime = (checked == true) ? DateTime.now() : null;
                idea.timeChecked = newTime;
                onTimeCheckedChanged?.call(newTime);
              },
            ),
          ),
        ),
        title: Text(
          idea.title.isEmpty ? 'Sin título' : idea.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: idea.notes.isNotEmpty ? Text(idea.notes) : null,
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      ),
    );
  }
}