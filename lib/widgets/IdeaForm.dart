import 'package:flutter/material.dart';

import '../models/idea.dart';

/// Muestra un diálogo para editar una Idea.
/// Devuelve la Idea actualizada si se guarda, o null si se cancela.
Future<Idea?> showEditIdeaDialog(BuildContext context, Idea idea) {
  final titleController = TextEditingController(text: idea.title);
  final notesController = TextEditingController(text: idea.notes);

  final formKey = GlobalKey<FormState>();

  return showDialog<Idea>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title:  TextFormField(
          controller: titleController,
        ),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child:           TextFormField(
              controller: notesController,
              decoration: InputDecoration(labelText: 'Notas'),
              maxLines: 4,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(null),
            child: Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                idea.title = titleController.text.trim();
                idea.notes = notesController.text.trim();
                Navigator.of(context).pop(idea);
              }
            },
            child: Text('Guardar'),
          ),
        ],
      );
    },
  );
}
