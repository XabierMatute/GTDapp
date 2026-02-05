import '../models/idea.dart';
import '../widgets/IdeaForm.dart';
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
  Idea _idea = Idea();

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
            Text('ID: ${_idea.id}', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Título: ${_idea.title.isEmpty ? "(vacío)" : _idea.title}'),
            SizedBox(height: 8),
            Text('Notas: ${_idea.notes.isEmpty ? "(vacío)" : _idea.notes}'),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                final updatedIdea = await showEditIdeaDialog(context, _idea);
                if (updatedIdea != null) {
                  setState(() {
                    _idea = updatedIdea;
                  });
                }
              },
              child: Text('Editar Idea'),
            ),
          ],
        ),
      ),
    );
  }
}