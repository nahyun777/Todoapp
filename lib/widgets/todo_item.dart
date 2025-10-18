import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../models/category.dart' as models;
import 'category_chip.dart';
import 'priority_indicator.dart';

class TodoItem extends StatelessWidget {
  final Todo todo;
  final models.Category? category;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TodoItem({
    Key? key,
    required this.todo,
    this.category,
    required this.onTap,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // 완료 체크박스
                  Checkbox(
                    value: todo.isCompleted,
                    onChanged: (_) => onToggle(),
                    activeColor: Theme.of(context).primaryColor,
                  ),
                  // 제목
                  Expanded(
                    child: Text(
                      todo.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        decoration: todo.isCompleted 
                            ? TextDecoration.lineThrough 
                            : TextDecoration.none,
                        color: todo.isCompleted 
                            ? Colors.grey[600] 
                            : null,
                      ),
                    ),
                  ),
                  // 우선순위 표시
                  PriorityIndicator(priority: todo.priority),
                ],
              ),
              
              // 설명
              if (todo.description != null && todo.description!.isNotEmpty) ...[
                const SizedBox(height: 8),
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
              
              const SizedBox(height: 12),
              
              // 하단 정보
              Row(
                children: [
                  // 카테고리 칩
                  if (category != null) ...[
                    CategoryChip(category: category!),
                    const SizedBox(width: 8),
                  ],
                  
                  // 마감일
                  if (todo.dueDate != null) ...[
                    Icon(
                      Icons.schedule,
                      size: 16,
                      color: _getDueDateColor(todo.dueDate!),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatDueDate(todo.dueDate!),
                      style: TextStyle(
                        fontSize: 12,
                        color: _getDueDateColor(todo.dueDate!),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  
                  const Spacer(),
                  
                  // 액션 버튼들
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 수정 버튼
                      IconButton(
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit, size: 20),
                        color: Colors.grey[600],
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      // 삭제 버튼
                      IconButton(
                        onPressed: onDelete,
                        icon: const Icon(Icons.delete, size: 20),
                        color: Colors.red[600],
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getDueDateColor(DateTime dueDate) {
    final now = DateTime.now();
    final difference = dueDate.difference(now).inDays;
    
    if (difference < 0) {
      return Colors.red; // 지난 날짜
    } else if (difference == 0) {
      return Colors.orange; // 오늘
    } else if (difference <= 3) {
      return Colors.amber; // 3일 이내
    } else {
      return Colors.grey; // 나머지
    }
  }

  String _formatDueDate(DateTime dueDate) {
    final now = DateTime.now();
    final difference = dueDate.difference(now).inDays;
    
    if (difference < 0) {
      return '${-difference}일 지남';
    } else if (difference == 0) {
      return '오늘';
    } else if (difference == 1) {
      return '내일';
    } else if (difference <= 7) {
      return '$difference일 후';
    } else {
      return '${dueDate.month}/${dueDate.day}';
    }
  }
}
