import 'package:flutter/foundation.dart';
import '../models/todo.dart';
import '../services/database_service.dart';

class TodoProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  
  List<Todo> _todos = [];
  List<Todo> _filteredTodos = [];
  String _searchQuery = '';
  TodoFilter _currentFilter = TodoFilter.all;
  TodoSort _currentSort = TodoSort.createdAtDesc;
  bool _isLoading = false;

  // Getters
  List<Todo> get todos => _filteredTodos;
  List<Todo> get allTodos => _todos;
  String get searchQuery => _searchQuery;
  TodoFilter get currentFilter => _currentFilter;
  TodoSort get currentSort => _currentSort;
  bool get isLoading => _isLoading;

  // 통계
  int get totalTodos => _todos.length;
  int get completedTodos => _todos.where((todo) => todo.isCompleted).length;
  int get pendingTodos => _todos.where((todo) => !todo.isCompleted).length;

  // 초기화
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      await loadTodos();
    } catch (e) {
      debugPrint('Error initializing todos: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 할 일 목록 로드
  Future<void> loadTodos() async {
    try {
      _todos = await _databaseService.getAllTodos();
      _applyFiltersAndSort();
    } catch (e) {
      debugPrint('Error loading todos: $e');
      _todos = [];
      _filteredTodos = [];
    }
    notifyListeners();
  }

  // 할 일 추가
  Future<bool> addTodo(Todo todo) async {
    try {
      final id = await _databaseService.insertTodo(todo);
      final newTodo = todo.copyWith(id: id);
      _todos.insert(0, newTodo);
      _applyFiltersAndSort();
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error adding todo: $e');
      return false;
    }
  }

  // 할 일 수정
  Future<bool> updateTodo(Todo todo) async {
    try {
      final success = await _databaseService.updateTodo(todo);
      if (success > 0) {
        final index = _todos.indexWhere((t) => t.id == todo.id);
        if (index != -1) {
          _todos[index] = todo;
          _applyFiltersAndSort();
          notifyListeners();
        }
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error updating todo: $e');
      return false;
    }
  }

  // 할 일 삭제
  Future<bool> deleteTodo(int id) async {
    try {
      final success = await _databaseService.deleteTodo(id);
      if (success > 0) {
        _todos.removeWhere((todo) => todo.id == id);
        _applyFiltersAndSort();
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error deleting todo: $e');
      return false;
    }
  }

  // 할 일 완료 상태 토글
  Future<bool> toggleTodoCompletion(int id) async {
    try {
      final todo = _todos.firstWhere((t) => t.id == id);
      final updatedTodo = todo.copyWith(
        isCompleted: !todo.isCompleted,
        updatedAt: DateTime.now(),
      );
      return await updateTodo(updatedTodo);
    } catch (e) {
      debugPrint('Error toggling todo completion: $e');
      return false;
    }
  }

  // 검색
  void searchTodos(String query) {
    _searchQuery = query;
    _applyFiltersAndSort();
    notifyListeners();
  }

  // 필터 변경
  void setFilter(TodoFilter filter) {
    _currentFilter = filter;
    _applyFiltersAndSort();
    notifyListeners();
  }

  // 정렬 변경
  void setSort(TodoSort sort) {
    _currentSort = sort;
    _applyFiltersAndSort();
    notifyListeners();
  }

  // 필터와 정렬 적용
  void _applyFiltersAndSort() {
    List<Todo> filtered = List.from(_todos);

    // 검색 필터 적용
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((todo) {
        return todo.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               (todo.description?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
      }).toList();
    }

    // 상태 필터 적용
    switch (_currentFilter) {
      case TodoFilter.all:
        break;
      case TodoFilter.completed:
        filtered = filtered.where((todo) => todo.isCompleted).toList();
        break;
      case TodoFilter.pending:
        filtered = filtered.where((todo) => !todo.isCompleted).toList();
        break;
    }

    // 정렬 적용
    switch (_currentSort) {
      case TodoSort.createdAtDesc:
        filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case TodoSort.createdAtAsc:
        filtered.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        break;
      case TodoSort.dueDateAsc:
        filtered.sort((a, b) {
          if (a.dueDate == null && b.dueDate == null) return 0;
          if (a.dueDate == null) return 1;
          if (b.dueDate == null) return -1;
          return a.dueDate!.compareTo(b.dueDate!);
        });
        break;
      case TodoSort.dueDateDesc:
        filtered.sort((a, b) {
          if (a.dueDate == null && b.dueDate == null) return 0;
          if (a.dueDate == null) return 1;
          if (b.dueDate == null) return -1;
          return b.dueDate!.compareTo(a.dueDate!);
        });
        break;
      case TodoSort.priorityDesc:
        filtered.sort((a, b) => b.priority.compareTo(a.priority));
        break;
      case TodoSort.priorityAsc:
        filtered.sort((a, b) => a.priority.compareTo(b.priority));
        break;
      case TodoSort.alphabeticalAsc:
        filtered.sort((a, b) => a.title.compareTo(b.title));
        break;
      case TodoSort.alphabeticalDesc:
        filtered.sort((a, b) => b.title.compareTo(a.title));
        break;
    }

    _filteredTodos = filtered;
  }

  // 모든 할 일 삭제
  Future<bool> deleteAllTodos() async {
    try {
      final success = await _databaseService.deleteAllTodos();
      if (success >= 0) {
        _todos.clear();
        _filteredTodos.clear();
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error deleting all todos: $e');
      return false;
    }
  }

  // 완료된 할 일만 삭제
  Future<bool> deleteCompletedTodos() async {
    try {
      final completedTodos = _todos.where((todo) => todo.isCompleted).toList();
      for (final todo in completedTodos) {
        await _databaseService.deleteTodo(todo.id!);
      }
      _todos.removeWhere((todo) => todo.isCompleted);
      _applyFiltersAndSort();
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error deleting completed todos: $e');
      return false;
    }
  }
}

// 필터 열거형
enum TodoFilter {
  all,
  completed,
  pending,
}

// 정렬 열거형
enum TodoSort {
  createdAtDesc,
  createdAtAsc,
  dueDateAsc,
  dueDateDesc,
  priorityDesc,
  priorityAsc,
  alphabeticalAsc,
  alphabeticalDesc,
}

// 정렬 옵션 텍스트
extension TodoSortExtension on TodoSort {
  String get displayName {
    switch (this) {
      case TodoSort.createdAtDesc:
        return '최신순';
      case TodoSort.createdAtAsc:
        return '오래된순';
      case TodoSort.dueDateAsc:
        return '마감일 빠른순';
      case TodoSort.dueDateDesc:
        return '마감일 늦은순';
      case TodoSort.priorityDesc:
        return '우선순위 높은순';
      case TodoSort.priorityAsc:
        return '우선순위 낮은순';
      case TodoSort.alphabeticalAsc:
        return '가나다순';
      case TodoSort.alphabeticalDesc:
        return '가나다 역순';
    }
  }
}
