import 'package:flutter/foundation.dart';
import '../models/category.dart' as models;
import '../services/database_service.dart';

class CategoryProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  
  List<models.Category> _categories = [];
  bool _isLoading = false;

  // Getters
  List<models.Category> get categories => _categories;
  bool get isLoading => _isLoading;

  // 초기화
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      await loadCategories();
    } catch (e) {
      debugPrint('Error initializing categories: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 카테고리 목록 로드
  Future<void> loadCategories() async {
    try {
      _categories = await _databaseService.getAllCategories();
    } catch (e) {
      debugPrint('Error loading categories: $e');
      _categories = [];
    }
    notifyListeners();
  }

  // 카테고리 추가
  Future<bool> addCategory(models.Category category) async {
    try {
      // 중복 이름 체크
      if (_categories.any((c) => c.name.toLowerCase() == category.name.toLowerCase())) {
        return false;
      }

      final id = await _databaseService.insertCategory(category);
      final newCategory = category.copyWith(id: id);
      _categories.add(newCategory);
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error adding category: $e');
      return false;
    }
  }

  // 카테고리 수정
  Future<bool> updateCategory(models.Category category) async {
    try {
      // 중복 이름 체크 (자기 자신 제외)
      if (_categories.any((c) => 
          c.id != category.id && 
          c.name.toLowerCase() == category.name.toLowerCase())) {
        return false;
      }

      final success = await _databaseService.updateCategory(category);
      if (success > 0) {
        final index = _categories.indexWhere((c) => c.id == category.id);
        if (index != -1) {
          _categories[index] = category;
          notifyListeners();
        }
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error updating category: $e');
      return false;
    }
  }

  // 카테고리 삭제
  Future<bool> deleteCategory(int id) async {
    try {
      // 기본 카테고리는 삭제할 수 없음
      if (id <= 5) {
        return false;
      }

      final success = await _databaseService.deleteCategory(id);
      if (success > 0) {
        _categories.removeWhere((category) => category.id == id);
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error deleting category: $e');
      return false;
    }
  }

  // ID로 카테고리 찾기
  models.Category? getCategoryById(int? id) {
    if (id == null) return null;
    try {
      return _categories.firstWhere((category) => category.id == id);
    } catch (e) {
      return null;
    }
  }

  // 이름으로 카테고리 찾기
  models.Category? getCategoryByName(String name) {
    try {
      return _categories.firstWhere(
        (category) => category.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  // 카테고리 존재 여부 확인
  bool categoryExists(String name) {
    return _categories.any(
      (category) => category.name.toLowerCase() == name.toLowerCase(),
    );
  }

  // 사용 가능한 색상 목록
  static const List<String> availableColors = [
    '#2196F3', // Blue
    '#4CAF50', // Green
    '#FF9800', // Orange
    '#F44336', // Red
    '#9C27B0', // Purple
    '#00BCD4', // Cyan
    '#FFC107', // Amber
    '#795548', // Brown
    '#607D8B', // Blue Grey
    '#E91E63', // Pink
    '#3F51B5', // Indigo
    '#009688', // Teal
  ];

  // 사용되지 않은 색상 찾기
  String getUnusedColor() {
    final usedColors = _categories.map((c) => c.color).toSet();
    for (final color in availableColors) {
      if (!usedColors.contains(color)) {
        return color;
      }
    }
    // 모든 색상이 사용 중이면 첫 번째 색상 반환
    return availableColors.first;
  }

  // 카테고리 통계
  Map<String, int> getCategoryStats() {
    // 이 메서드는 TodoProvider에서 호출되어야 함
    // 여기서는 빈 맵을 반환
    return {};
  }
}
