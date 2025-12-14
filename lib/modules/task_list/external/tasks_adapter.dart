part of 'tasks_repository.dart';

extension TaskAdapter on Task {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'title': title, 'taskStatus': taskStatus};
  }

  static Task fromMap(Map<String, dynamic> map) {
    return Task(
      map['title'] as String,
      taskStatus: map['taskStatus'] as TaskStatus,
    );
  }

  String toJson() => json.encode(toMap());

  static Task fromJson(String source) =>
      TaskAdapter.fromMap(json.decode(source) as Map<String, dynamic>);

  static List<Task> fromList(List<String> list) =>
      list.map((e) => TaskAdapter.fromJson(e)).toList();

  static List<String> toStringList(List<Task> list) =>
      list.map((e) => e.toString()).toList();
}
