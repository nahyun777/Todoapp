class Category {
  final int? id;
  final String name;
  final String color; // 헥스 컬러 코드
  final DateTime createdAt;

  Category({
    this.id,
    required this.name,
    required this.color,
    required this.createdAt,
  });

  // JSON으로 변환
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'color': color,
      'created_at': createdAt.toIso8601String(),
    };
  }

  // JSON에서 객체 생성
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      color: json['color'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  // 복사본 생성 (수정 시 사용)
  Category copyWith({
    int? id,
    String? name,
    String? color,
    DateTime? createdAt,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'Category{id: $id, name: $name, color: $color}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Category && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// 기본 카테고리들 (아이보리 테마)
class DefaultCategories {
  static final List<Category> categories = [
    Category(
      id: 1,
      name: '업무',
      color: '#D4B896', // 아이보리 베이지
      createdAt: DateTime.now(),
    ),
    Category(
      id: 2,
      name: '개인',
      color: '#A8C8A8', // 민트 그린
      createdAt: DateTime.now(),
    ),
    Category(
      id: 3,
      name: '쇼핑',
      color: '#F4D1AE', // 피치
      createdAt: DateTime.now(),
    ),
    Category(
      id: 4,
      name: '건강',
      color: '#E8A87C', // 코랄
      createdAt: DateTime.now(),
    ),
    Category(
      id: 5,
      name: '학습',
      color: '#C8A882', // 골드 베이지
      createdAt: DateTime.now(),
    ),
  ];
}
