import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../providers/category_provider.dart';
import '../models/todo.dart';
import '../widgets/todo_item.dart';
import '../widgets/calendar_widget.dart';
import '../utils/constants.dart';
import 'add_todo_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearchVisible = false;
  bool _isCalendarView = true; // 달력 뷰 기본값
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TodoProvider>().initialize();
      context.read<CategoryProvider>().initialize();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Consumer2<TodoProvider, CategoryProvider>(
        builder: (context, todoProvider, categoryProvider, child) {
          if (todoProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return Column(
            children: [
              _buildStatsSection(todoProvider),
              _buildFilterSection(todoProvider, categoryProvider),
              Expanded(
                child: _isCalendarView 
                    ? _buildCalendarView(todoProvider, categoryProvider)
                    : _buildTodoList(todoProvider, categoryProvider),
              ),
            ],
          );
        },
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: [AppConstants.primaryColor, AppConstants.accentColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppConstants.primaryColor.withOpacity(0.4),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () => _navigateToAddTodo(),
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(
            Icons.add_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text(
        AppStrings.appName,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: AppConstants.fontSizeTitle,
        ),
      ),
      backgroundColor: AppConstants.primaryColor,
      foregroundColor: Colors.white,
      elevation: 2,
      actions: [
        IconButton(
          onPressed: _toggleSearch,
          icon: Icon(_isSearchVisible ? Icons.close : Icons.search),
        ),
        IconButton(
          onPressed: _toggleView,
          icon: Icon(_isCalendarView ? Icons.list : Icons.calendar_month),
          tooltip: _isCalendarView ? '목록 보기' : '달력 보기',
        ),
        PopupMenuButton<String>(
          onSelected: _handleMenuAction,
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'sort',
              child: Row(
                children: [
                  Icon(Icons.sort),
                  SizedBox(width: 8),
                  Text('정렬'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'filter',
              child: Row(
                children: [
                  Icon(Icons.filter_list),
                  SizedBox(width: 8),
                  Text('필터'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'settings',
              child: Row(
                children: [
                  Icon(Icons.settings),
                  SizedBox(width: 8),
                  Text('설정'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatsSection(TodoProvider todoProvider) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppConstants.softPink,
            AppConstants.softBlue,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppConstants.primaryColor.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              '전체',
              todoProvider.totalTodos.toString(),
              AppConstants.primaryColor,
              Icons.assignment_outlined,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildStatCard(
              '완료',
              todoProvider.completedTodos.toString(),
              AppConstants.successColor,
              Icons.check_circle_outline,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildStatCard(
              '대기',
              todoProvider.pendingTodos.toString(),
              AppConstants.warningColor,
              Icons.schedule_outlined,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: AppConstants.textSecondaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection(TodoProvider todoProvider, CategoryProvider categoryProvider) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        children: [
          // 검색창
          if (_isSearchVisible) ...[
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: AppStrings.search,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () {
                    _searchController.clear();
                    todoProvider.searchTodos('');
                  },
                  icon: const Icon(Icons.clear),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) => todoProvider.searchTodos(value),
            ),
            const SizedBox(height: 16),
          ],
          
          // 필터 칩들
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(
                        '전체',
                        todoProvider.currentFilter == TodoFilter.all,
                        () => todoProvider.setFilter(TodoFilter.all),
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        '대기중',
                        todoProvider.currentFilter == TodoFilter.pending,
                        () => todoProvider.setFilter(TodoFilter.pending),
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        '완료됨',
                        todoProvider.currentFilter == TodoFilter.completed,
                        () => todoProvider.setFilter(TodoFilter.completed),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          gradient: isSelected 
              ? LinearGradient(
                  colors: [AppConstants.primaryColor, AppConstants.accentColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : AppConstants.secondaryColor.withOpacity(0.3),
          borderRadius: BorderRadius.circular(25),
          boxShadow: isSelected ? [
            BoxShadow(
              color: AppConstants.primaryColor.withOpacity(0.3),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              const Icon(
                Icons.check_circle,
                size: 16,
                color: Colors.white,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : AppConstants.textPrimaryColor,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarView(TodoProvider todoProvider, CategoryProvider categoryProvider) {
    return CalendarWidget(
      todos: todoProvider.todos,
      categories: categoryProvider.categories,
      selectedDate: _selectedDate,
      onDateSelected: (date) {
        setState(() {
          _selectedDate = date;
        });
      },
      onDateDoubleTap: (date) {
        setState(() {
          _selectedDate = date;
        });
        _navigateToAddTodo();
      },
      onTodoTap: (todo) => _navigateToEditTodo(todo),
      onTodoToggle: (todo) => todoProvider.toggleTodoCompletion(todo.id!),
      onTodoEdit: (todo) => _navigateToEditTodo(todo),
      onTodoDelete: (todo) => _showDeleteDialog(todoProvider, todo),
    );
  }

  Widget _buildTodoList(TodoProvider todoProvider, CategoryProvider categoryProvider) {
    if (todoProvider.todos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.checklist,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              '할 일이 없습니다',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '새로운 할 일을 추가해보세요!',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: todoProvider.todos.length,
      itemBuilder: (context, index) {
        final todo = todoProvider.todos[index];
        final category = categoryProvider.getCategoryById(todo.categoryId);
        
        return TodoItem(
          todo: todo,
          category: category,
          onTap: () => _navigateToEditTodo(todo),
          onToggle: () => todoProvider.toggleTodoCompletion(todo.id!),
          onEdit: () => _navigateToEditTodo(todo),
          onDelete: () => _showDeleteDialog(todoProvider, todo),
        );
      },
    );
  }

  void _toggleSearch() {
    setState(() {
      _isSearchVisible = !_isSearchVisible;
      if (!_isSearchVisible) {
        _searchController.clear();
        context.read<TodoProvider>().searchTodos('');
      }
    });
  }

  void _toggleView() {
    setState(() {
      _isCalendarView = !_isCalendarView;
    });
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'sort':
        _showSortDialog();
        break;
      case 'filter':
        _showFilterDialog();
        break;
      case 'settings':
        _navigateToSettings();
        break;
    }
  }

  void _navigateToAddTodo() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddTodoScreen(
          initialDate: _isCalendarView ? _selectedDate : null,
        ),
      ),
    );
  }

  void _navigateToEditTodo(Todo todo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddTodoScreen(todo: todo),
      ),
    );
  }

  void _navigateToSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SettingsScreen(),
      ),
    );
  }

  void _showDeleteDialog(TodoProvider todoProvider, Todo todo) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.deleteTodoConfirm),
        content: Text('"${todo.title}"를 삭제하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () {
              todoProvider.deleteTodo(todo.id!);
              Navigator.pop(context);
            },
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
  }

  void _showSortDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.sort),
        content: Consumer<TodoProvider>(
          builder: (context, todoProvider, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: TodoSort.values.map((sort) {
                return RadioListTile<TodoSort>(
                  title: Text(sort.displayName),
                  value: sort,
                  groupValue: todoProvider.currentSort,
                  onChanged: (value) {
                    if (value != null) {
                      todoProvider.setSort(value);
                      Navigator.pop(context);
                    }
                  },
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }

  void _showFilterDialog() {
    // 필터 다이얼로그는 이미 UI에 구현되어 있음
    // 필요시 추가 필터 옵션을 여기에 구현
  }
}
