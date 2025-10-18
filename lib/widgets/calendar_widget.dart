import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/todo.dart';
import '../models/category.dart' as models;
import '../utils/constants.dart';

class CalendarWidget extends StatefulWidget {
  final List<Todo> todos;
  final List<models.Category> categories;
  final Function(Todo) onTodoTap;
  final Function(Todo) onTodoToggle;
  final Function(Todo) onTodoEdit;
  final Function(Todo) onTodoDelete;
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;
  final Function(DateTime)? onDateDoubleTap;

  const CalendarWidget({
    Key? key,
    required this.todos,
    required this.categories,
    required this.onTodoTap,
    required this.onTodoToggle,
    required this.onTodoEdit,
    required this.onTodoDelete,
    required this.selectedDate,
    required this.onDateSelected,
    this.onDateDoubleTap,
  }) : super(key: key);

  @override
  State<CalendarWidget> createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  late DateTime _currentMonth;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _currentMonth = DateTime(widget.selectedDate.year, widget.selectedDate.month);
    _selectedDate = widget.selectedDate;
  }

  @override
  void didUpdateWidget(CalendarWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedDate != oldWidget.selectedDate) {
      _selectedDate = widget.selectedDate;
      _currentMonth = DateTime(widget.selectedDate.year, widget.selectedDate.month);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCalendarHeader(),
          _buildCalendarGrid(),
          const SizedBox(height: 16),
          _buildSelectedDateTodos(),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _previousMonth,
            icon: const Icon(Icons.chevron_left),
            style: IconButton.styleFrom(
              backgroundColor: Colors.grey[100],
              foregroundColor: AppConstants.primaryColor,
            ),
          ),
          Text(
            DateFormat('yyyy년 MM월').format(_currentMonth),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            onPressed: _nextMonth,
            icon: const Icon(Icons.chevron_right),
            style: IconButton.styleFrom(
              backgroundColor: Colors.grey[100],
              foregroundColor: AppConstants.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final firstDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month, 1);
    final lastDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0);
    final firstDayOfWeek = firstDayOfMonth.weekday;
    final daysInMonth = lastDayOfMonth.day;

    // 요일 헤더
    final weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // 요일 헤더
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: AppConstants.primaryColor.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: weekdays.map((day) => Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppConstants.primaryColor,
                    ),
                  ),
                ),
              )).toList(),
            ),
          ),
          // 달력 그리드
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: _buildCalendarRows(firstDayOfWeek, daysInMonth),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCalendarRows(int firstDayOfWeek, int daysInMonth) {
    List<Widget> rows = [];
    List<Widget> currentWeek = [];
    
    // 첫 주의 빈 칸들
    for (int i = 1; i < firstDayOfWeek; i++) {
      currentWeek.add(Expanded(child: Container()));
    }
    
    // 날짜들
    for (int day = 1; day <= daysInMonth; day++) {
      final date = DateTime(_currentMonth.year, _currentMonth.month, day);
      final isSelected = _isSameDay(date, _selectedDate);
      final isToday = _isSameDay(date, DateTime.now());
      final todosForDay = _getTodosForDate(date);
      
      currentWeek.add(Expanded(
        child: _buildDayCell(date, day, isSelected, isToday, todosForDay),
      ));
      
      // 일요일이면 새 행 시작
      if (date.weekday == 7) {
        rows.add(Row(children: currentWeek));
        currentWeek = [];
      }
    }
    
    // 마지막 주 처리
    if (currentWeek.isNotEmpty) {
      // 남은 빈 칸들 채우기
      while (currentWeek.length < 7) {
        currentWeek.add(Expanded(child: Container()));
      }
      rows.add(Row(children: currentWeek));
    }
    
    return rows;
  }

  Widget _buildDayCell(DateTime date, int day, bool isSelected, bool isToday, List<Todo> todos) {
    return GestureDetector(
      onTap: () => _selectDate(date),
      onDoubleTap: () => widget.onDateDoubleTap?.call(date),
      child: Container(
        margin: const EdgeInsets.all(2),
        height: 60,
        decoration: BoxDecoration(
          color: isSelected 
              ? AppConstants.primaryColor 
              : isToday 
                  ? AppConstants.primaryColor.withOpacity(0.1)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isToday && !isSelected
              ? Border.all(color: AppConstants.primaryColor, width: 1)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day.toString(),
              style: TextStyle(
                fontSize: 16,
                fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.normal,
                color: isSelected 
                    ? Colors.white 
                    : isToday 
                        ? AppConstants.primaryColor
                        : Colors.black87,
              ),
            ),
            if (todos.isNotEmpty) ...[
              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 완료된 할 일 점
                  if (todos.any((todo) => todo.isCompleted))
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppConstants.successColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  if (todos.any((todo) => todo.isCompleted) && 
                      todos.any((todo) => !todo.isCompleted))
                    const SizedBox(width: 2),
                  // 미완료 할 일 점
                  if (todos.any((todo) => !todo.isCompleted))
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : AppConstants.warningColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedDateTodos() {
    final selectedDateTodos = _getTodosForDate(_selectedDate);
    
    if (selectedDateTodos.isEmpty) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppConstants.softPink.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppConstants.primaryColor.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(
              Icons.event_available_outlined,
              size: 48,
              color: AppConstants.primaryColor.withOpacity(0.6),
            ),
            const SizedBox(height: 12),
            Text(
              '${DateFormat('MM월 dd일').format(_selectedDate)}에는\n할 일이 없습니다',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: AppConstants.textSecondaryColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '날짜를 더블탭하여 할 일을 추가해보세요!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: AppConstants.textHintColor,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppConstants.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${DateFormat('MM월 dd일').format(_selectedDate)} 할 일',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppConstants.textPrimaryColor,
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...selectedDateTodos.map((todo) => _buildTodoItem(todo)),
        ],
      ),
    );
  }

  Widget _buildTodoItem(Todo todo) {
    final category = widget.categories.firstWhere(
      (c) => c.id == todo.categoryId,
      orElse: () => models.Category(
        id: null,
        name: '기타',
        color: '#9E9E9E',
        createdAt: DateTime.now(),
      ),
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          // 완료 체크박스
          Checkbox(
            value: todo.isCompleted,
            onChanged: (_) => widget.onTodoToggle(todo),
            activeColor: AppConstants.primaryColor,
          ),
          // 할 일 내용
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  todo.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    decoration: todo.isCompleted 
                        ? TextDecoration.lineThrough 
                        : TextDecoration.none,
                    color: todo.isCompleted 
                        ? Colors.grey[600] 
                        : Colors.black87,
                  ),
                ),
                if (todo.description != null && todo.description!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    todo.description!,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      decoration: todo.isCompleted 
                          ? TextDecoration.lineThrough 
                          : TextDecoration.none,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    // 카테고리 칩
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _parseColor(category.color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _parseColor(category.color).withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        category.name,
                        style: TextStyle(
                          fontSize: 12,
                          color: _parseColor(category.color),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // 우선순위 표시
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: _getPriorityColor(todo.priority).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _getPriorityText(todo.priority),
                        style: TextStyle(
                          fontSize: 10,
                          color: _getPriorityColor(todo.priority),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // 액션 버튼들
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => widget.onTodoEdit(todo),
                icon: const Icon(Icons.edit, size: 20),
                color: Colors.grey[600],
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                padding: EdgeInsets.zero,
              ),
              IconButton(
                onPressed: () => widget.onTodoDelete(todo),
                icon: const Icon(Icons.delete, size: 20),
                color: Colors.red[600],
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _previousMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
    });
  }

  void _selectDate(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
    widget.onDateSelected(date);
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year && 
           date1.month == date2.month && 
           date1.day == date2.day;
  }

  List<Todo> _getTodosForDate(DateTime date) {
    return widget.todos.where((todo) {
      if (todo.dueDate == null) return false;
      return _isSameDay(todo.dueDate!, date);
    }).toList();
  }

  Color _parseColor(String colorString) {
    try {
      String hexColor = colorString.replaceAll('#', '');
      if (hexColor.length == 6) {
        return Color(int.parse('FF$hexColor', radix: 16));
      }
    } catch (e) {
      debugPrint('Error parsing color: $colorString');
    }
    return Colors.grey;
  }

  Color _getPriorityColor(int priority) {
    switch (priority) {
      case 3:
        return const Color(0xFFF44336); // Red
      case 2:
        return const Color(0xFFFF9800); // Orange
      case 1:
      default:
        return const Color(0xFF4CAF50); // Green
    }
  }

  String _getPriorityText(int priority) {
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
}
