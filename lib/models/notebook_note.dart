class NotebookNote {
  NotebookNote({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.updatedAt,
    this.isPinned = false,
    this.deletedAt,
  });

  final String id;
  String title;
  String body;
  final DateTime createdAt;
  DateTime updatedAt;
  bool isPinned;
  DateTime? deletedAt;

  bool get isDeleted => deletedAt != null;

  bool get willBeRemoved => deletedAt != null && DateTime.now().difference(deletedAt!).inDays >= 30;

  int get deletedDaysAgo => deletedAt == null ? 0 : DateTime.now().difference(deletedAt!).inDays;
}
