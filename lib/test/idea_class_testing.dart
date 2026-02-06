// dart
import '../models/idea.dart';
import '../widgets/idea_form.dart';
import '../widgets/idea_tile.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Idea Editor',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: IdeaPage(),
    );
  }
}

class IdeaPage extends StatefulWidget {
  @override
  _IdeaPageState createState() => _IdeaPageState();
}

class _IdeaPageState extends State<IdeaPage> {
  List<Idea> _ideas = [Idea(), Idea()]; // ahora hay dos ideas por defecto

  String _formatTimeChecked(DateTime? dt) {
    if (dt == null) return '(nunca)';
    return dt.toLocal().toString().split('.').first;
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final item = _ideas.removeAt(oldIndex);
      _ideas.insert(newIndex, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Editar Idea Demo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ReorderableListView(
                onReorder: _onReorder,
                children: _ideas.map((idea) {
                  return Container(
                    key: ValueKey(idea.id),
                    margin: const EdgeInsets.only(bottom: 8.0),
                    child: IdeaTile(
                      idea: idea,
                      onTimeCheckedChanged: (newTime) {
                        setState(() {
                          final idx = _ideas.indexWhere((i) => i.id == idea.id);
                          if (idx != -1) _ideas[idx].timeChecked = newTime;
                        });
                      },
                      onTap: () async {
                        final updatedIdea = await showEditIdeaDialog(context, idea);
                        if (updatedIdea != null) {
                          setState(() {
                            final idx = _ideas.indexWhere((i) => i.id == idea.id);
                            if (idx != -1) _ideas[idx] = updatedIdea;
                          });
                        }
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 16),
            // detalles de cada idea
            ..._ideas.map((i) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ID: ${i.id}', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('Título: ${i.title.isEmpty ? "(vacío)" : i.title}'),
                    SizedBox(height: 4),
                    Text('Notas: ${i.notes.isEmpty ? "(vacío)" : i.notes}'),
                    SizedBox(height: 4),
                    Text('Última comprobación: ${_formatTimeChecked(i.timeChecked)}'),
                    SizedBox(height: 12),
                  ],
                )).toList(),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _ideas.add(Idea()); // añade otra idea si se desea
                });
              },
              child: Text('Añadir idea'),
            ),
          ],
        ),
      ),
    );
  }
}