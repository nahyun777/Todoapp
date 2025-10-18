class Todo {
  final int? id;
  final String title;
  final String? description;
  final int? categoryId;
  final int priority; // 1: 낮음, 2: 보통, 3: 높음
  final bool isCompleted;
  final DateTime? dueDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  Todo({
    this.id,
    required this.title,
    this.description,
    this.categoryId,
    this.priority = 1,
    this.isCompleted = false,
    this.dueDate,
    required this.createdAt,
    required this.updatedAt,
  });

  // JSON으로 변환
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category_id': categoryId,
      'priority': priority,
      'is_completed': isCompleted ? 1 : 0,
      'due_date': dueDate?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  // JSON에서 객체 생성
  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      categoryId: json['category_id'],
      priority: json['priority'] ?? 1,
      isCompleted: (json['is_completed'] ?? 0) == 1,
      dueDate: json['due_date'] != null 
          ? DateTime.parse(json['due_date']) 
          : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  // 복사본 생성 (수정 시 사용)
  Todo copyWith({
    int? id,
    String? title,
    String? description,
    int? categoryId,
    int? priority,
    bool? isCompleted,
    DateTime? dueDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate ?? this.dueDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // 우선순위 텍스트 반환
  String get priorityText {
    switch (priority) {
      case 3:
        return '높음';
      case 2:
        return '보통';
      case 1:
      default:
        return '낮음';
    }
  }

  // 우선순위 색상 반환
  String get priorityColor {
    switch (priority) {
      case 3:
        return '#F44336'; // Red
      case 2:
        return '#FF9800'; // Orange
      case 1:
      default:
        return '#4CAF50'; // Green
    }
  }

  @override
  String toString() {
    return 'Todo{id: $id, title: $title, priority: $priority, isCompleted: $isCompleted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Todo && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
