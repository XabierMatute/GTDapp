class Idea {
  static int _idCounter = 0;

  final int id;
  String title = "";
  String notes = "";

  Idea() : id = _idCounter++;

  @override
  String toString() {
    return 'Idea{id: $id, title: $title, notes: $notes}';
  }
}

