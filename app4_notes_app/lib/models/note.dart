/// A note, or a task (a note with a checkbox) when [isTask] is true.
class Note {
  const Note({
    required this.id,
    required this.title,
    required this.body,
    required this.updatedAt,
    this.isTask = false,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String body;
  final DateTime updatedAt;
  final bool isTask;
  final bool isDone;

  Note copyWith({
    String? title,
    String? body,
    DateTime? updatedAt,
    bool? isTask,
    bool? isDone,
  }) {
    return Note(
      id: id,
      title: title ?? this.title,
      body: body ?? this.body,
      updatedAt: updatedAt ?? this.updatedAt,
      isTask: isTask ?? this.isTask,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'updatedAt': updatedAt.millisecondsSinceEpoch,
        'isTask': isTask,
        'isDone': isDone,
      };

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        json['updatedAt'] as int? ?? 0,
      ),
      isTask: json['isTask'] as bool? ?? false,
      isDone: json['isDone'] as bool? ?? false,
    );
  }
}
