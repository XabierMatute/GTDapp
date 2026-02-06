// dart
// File: lib/models/idea.dart
import 'package:hive/hive.dart';

class Idea {
  String id;
  String title;
  String notes;
  DateTime? timeChecked;

  Idea({
    String? id,
    this.title = '',
    this.notes = '',
    this.timeChecked,
  }) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();
}

// Manual TypeAdapter
class IdeaAdapter extends TypeAdapter<Idea> {
  @override
  final int typeId = 0;

  @override
  Idea read(BinaryReader reader) {
    final id = reader.readString();
    final title = reader.readString();
    final notes = reader.readString();
    final hasTime = reader.readBool();
    final timeChecked = hasTime ? DateTime.fromMillisecondsSinceEpoch(reader.readInt()) : null;
    return Idea(id: id, title: title, notes: notes, timeChecked: timeChecked);
  }

  @override
  void write(BinaryWriter writer, Idea obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.title);
    writer.writeString(obj.notes);
    writer.writeBool(obj.timeChecked != null);
    if (obj.timeChecked != null) writer.writeInt(obj.timeChecked!.millisecondsSinceEpoch);
  }
}