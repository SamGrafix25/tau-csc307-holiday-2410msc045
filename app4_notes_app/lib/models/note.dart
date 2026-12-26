class Note {
  const Note({
    required this.id,
    required this.title,
    required this.body,
    required this.updatedAt,
    this.isTask = false,
    this.isDone = false,
    this.dueDate,
  });

  final String id;
  final String title;
  final String body;
  final DateTime updatedAt;
  final bool isTask;
  final bool isDone;
  final DateTime? dueDate;

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    return title.toLowerCase().contains(q) || body.toLowerCase().contains(q);
  }

  Note copyWith({bool? isDone}) => Note(
        id: id,
        title: title,
        body: body,
        updatedAt: updatedAt,
        isTask: isTask,
        isDone: isDone ?? this.isDone,
        dueDate: dueDate,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'updatedAt': updatedAt.toIso8601String(),
        'isTask': isTask,
        'isDone': isDone,
        'dueDate': dueDate?.toIso8601String(),
      };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
        id: json['id'] as String,
        title: json['title'] as String,
        body: json['body'] as String,
        updatedAt: DateTime.parse(json['updatedAt'] as String),
        isTask: json['isTask'] as bool,
        isDone: json['isDone'] as bool,
        dueDate: DateTime.tryParse(json['dueDate'] as String? ?? ''),
      );
}