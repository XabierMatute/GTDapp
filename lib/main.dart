// dart
// File: `lib/main.dart`
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/idea.dart';
import 'widgets/idea_tile.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(IdeaAdapter());
  await Hive.openBox('ideasBox');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ideas',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: IdeasPage(),
    );
  }
}

class IdeasPage extends StatefulWidget {
  @override
  _IdeasPageState createState() => _IdeasPageState();
}
// dart
// Modificaciones en `lib/main.dart`

class _IdeasPageState extends State<IdeasPage> {
  final _inputController = TextEditingController();
  late Box _box;
  List<Idea> _activeIdeas = [];
  List<Idea> _completedIdeas = [];

  @override
  void initState() {
    super.initState();
    _box = Hive.box('ideasBox');
    final stored = _box.get('ideas') as List<dynamic>?;
    final ideas = stored?.cast<Idea>() ?? [];
    _activeIdeas = ideas.where((idea) => idea.timeChecked == null).toList();
    _completedIdeas = ideas.where((idea) => idea.timeChecked != null).toList();
  }

  void _saveIdeas() => _box.put('ideas', [..._activeIdeas, ..._completedIdeas]);

  void _addIdea(String title) {
    final idea = Idea(title: title);
    setState(() {
      _activeIdeas.add(idea);
      _inputController.clear();
    });
    _saveIdeas();
  }

  void _onTimeCheckedChanged(Idea idea, DateTime? newTime) {
    setState(() {
      idea.timeChecked = newTime;
      if (newTime != null) {
        _activeIdeas.remove(idea);
        _completedIdeas.add(idea);
      } else {
        _completedIdeas.remove(idea);
        _activeIdeas.add(idea);
      }
    });
    _saveIdeas();
  }
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: Text('Ideas')),
    body: Column(
      children: [
        Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _inputController,
                  decoration: InputDecoration(hintText: 'Nueva idea...'),
                  onSubmitted: (v) {
                    if (v.trim().isNotEmpty) _addIdea(v.trim());
                  },
                ),
              ),
              IconButton(
                icon: Icon(Icons.add),
                onPressed: () {
                  final text = _inputController.text.trim();
                  if (text.isNotEmpty) _addIdea(text);
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            children: [
              _buildIdeasSection('Activas', _activeIdeas),
              _buildIdeasSection('Completadas', _completedIdeas, isCompleted: true),
            ],
          ),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () {
        final newIdea = Idea();
        _activeIdeas.add(newIdea);
        _editIdea(newIdea);
      },
      child: Icon(Icons.add),
    ),
  );
}


  Widget _buildIdeasSection(String title, List<Idea> ideas, {bool isCompleted = false}) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: ideas.length,
          onReorder: (oldIndex, newIndex) {
            setState(() {
              if (newIndex > oldIndex) newIndex -= 1;
              final item = ideas.removeAt(oldIndex);
              ideas.insert(newIndex, item);
            });
            _saveIdeas();
          },
          buildDefaultDragHandles: true,
          itemBuilder: (context, index) {
            final idea = ideas[index];
            return Dismissible(
              key: ValueKey(idea.id),
              background: Container(color: Colors.redAccent),
              direction: DismissDirection.endToStart,
              onDismissed: (_) {
                setState(() {
                  ideas.removeAt(index);
                });
                _saveIdeas();
              },
              child: ListTile(
                key: ValueKey('tile_${idea.id}'),
                title: IdeaTile(
                  idea: idea,
                  onTap: () => _editIdea(idea),
                  onTimeCheckedChanged: (newTime) => _onTimeCheckedChanged(idea, newTime),
                ),
                trailing: ReorderableDragStartListener(
                  index: index,
                  child: Icon(Icons.drag_handle),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

void _editIdea(Idea idea) {
  final titleController = TextEditingController(text: idea.title);
  final notesController = TextEditingController(text: idea.notes);
  final titleFocusNode = FocusNode();

  void saveIdea() {
    setState(() {
      idea.title = titleController.text.trim();
      idea.notes = notesController.text.trim();
    });
    _saveIdeas();
    Navigator.of(context).pop();
  }

  showDialog(
    context: context,
    builder: (context) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleFocusNode.requestFocus();
      });

      return AlertDialog(
        title: TextField(
          controller: titleController,
          focusNode: titleFocusNode,
          onSubmitted: (_) => saveIdea(), // Activa guardar al presionar Enter
        ),
        content: TextField(
          controller: notesController,
          decoration: InputDecoration(labelText: 'Notas'),
          maxLines: 4,
          onSubmitted: (_) => saveIdea(), // Activa guardar al presionar Enter
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: Text('Cancelar')),
          ElevatedButton(
            onPressed: saveIdea,
            child: Text('Guardar'),
          ),
        ],
      );
    },
  );
}
}