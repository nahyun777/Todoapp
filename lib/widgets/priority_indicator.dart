import 'package:flutter/material.dart';

class PriorityIndicator extends StatelessWidget {
  final int priority; // 1: 낮음, 2: 보통, 3: 높음
  final double size;
  final bool showText;

  const PriorityIndicator({
    Key? key,
    required this.priority,
    this.size = 16.0,
    this.showText = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final priorityData = _getPriorityData(priority);
    
    if (showText) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            priorityData.icon,
            size: size,
            color: priorityData.color,
          ),
          const SizedBox(width: 4),
          Text(
            priorityData.text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: priorityData.color,
            ),
          ),
        ],
      );
    } else {
      return Icon(
        priorityData.icon,
        size: size,
        color: priorityData.color,
      );
    }
  }

  PriorityData _getPriorityData(int priority) {
    switch (priority) {
      case 3:
        return PriorityData(
          icon: Icons.keyboard_arrow_up,
          color: const Color(0xFFF44336), // Red
          text: '높음',
        );
      case 2:
        return PriorityData(
          icon: Icons.remove,
          color: const Color(0xFFFF9800), // Orange
          text: '보통',
        );
      case 1:
      default:
        return PriorityData(
          icon: Icons.keyboard_arrow_down,
          color: const Color(0xFF4CAF50), // Green
          text: '낮음',
        );
    }
  }
}

class PriorityData {
  final IconData icon;
  final Color color;
  final String text;

  PriorityData({
    required this.icon,
    required this.color,
    required this.text,
  });
}

// 우선순위 선택을 위한 위젯
class PrioritySelector extends StatelessWidget {
  final int selectedPriority;
  final Function(int) onPriorityChanged;

  const PrioritySelector({
    Key? key,
    required this.selectedPriority,
    required this.onPriorityChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '우선순위',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildPriorityOption(1, '낮음', Icons.keyboard_arrow_down, const Color(0xFF4CAF50)),
            const SizedBox(width: 16),
            _buildPriorityOption(2, '보통', Icons.remove, const Color(0xFFFF9800)),
            const SizedBox(width: 16),
            _buildPriorityOption(3, '높음', Icons.keyboard_arrow_up, const Color(0xFFF44336)),
          ],
        ),
      ],
    );
  }

  Widget _buildPriorityOption(int priority, String text, IconData icon, Color color) {
    final isSelected = selectedPriority == priority;
    
    return GestureDetector(
      onTap: () => onPriorityChanged(priority),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? color : Colors.grey[600],
            ),
            const SizedBox(width: 8),
            Text(
              text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? color : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
