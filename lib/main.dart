import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Todo List MINI')),
        body: TodoScreen(),
      ),
    );
  }
}

class TodoScreen extends StatefulWidget {
  @override
  _TodoScreenState createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  // LISTA EN MEMORIA (se pierde al cerrar la app)
  List<String> _tareas = ['Aprender Flutter', 'Hacer MVP'];
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // INPUT PARA AÑADIR
        Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(hintText: 'Nueva tarea...'),
                ),
              ),
              IconButton(
                icon: Icon(Icons.add),
                onPressed: () {
                  if (_controller.text.isNotEmpty) {
                    setState(() {
                      _tareas.add(_controller.text);  // AÑADE
                      _controller.clear();           // LIMPIA INPUT
                    });
                  }
                },
              ),
            ],
          ),
        ),

        // LISTA VISUAL (CON BORRADO AL TOCAR)
        Expanded(
          child: ListView.builder(
            itemCount: _tareas.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(_tareas[index]),
                onTap: () {
                  setState(() {
                    _tareas.removeAt(index);  // BORRA AL TOCAR
                  });
                },
              );
            },
          ),
        ),
      ],
    );
  }
}