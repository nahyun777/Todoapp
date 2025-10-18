import 'package:flutter/material.dart';
import '../models/category.dart' as models;

class CategoryChip extends StatelessWidget {
  final models.Category category;
  final bool isSelected;
  final VoidCallback? onTap;

  const CategoryChip({
    Key? key,
    required this.category,
    this.isSelected = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected 
              ? _parseColor(category.color).withOpacity(0.2)
              : _parseColor(category.color).withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _parseColor(category.color).withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 색상 점
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: _parseColor(category.color),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            // 카테고리 이름
            Text(
              category.name,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: _parseColor(category.color),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _parseColor(String colorString) {
    try {
      // #RRGGBB 형식의 헥스 컬러를 파싱
      String hexColor = colorString.replaceAll('#', '');
      if (hexColor.length == 6) {
        return Color(int.parse('FF$hexColor', radix: 16));
      }
    } catch (e) {
      debugPrint('Error parsing color: $colorString');
    }
    // 기본 색상 반환
    return Colors.grey;
  }
}

// 카테고리 선택을 위한 칩 리스트 위젯
class CategoryChipList extends StatelessWidget {
  final List<models.Category> categories;
  final int? selectedCategoryId;
  final Function(models.Category?) onCategorySelected;

  const CategoryChipList({
    Key? key,
    required this.categories,
    this.selectedCategoryId,
    required this.onCategorySelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        // 전체 카테고리 옵션
        CategoryChip(
          category: models.Category(
            id: null,
            name: '전체',
            color: '#9E9E9E',
            createdAt: DateTime.now(),
          ),
          isSelected: selectedCategoryId == null,
          onTap: () => onCategorySelected(null),
        ),
        // 각 카테고리 칩
        ...categories.map((category) => CategoryChip(
          category: category,
          isSelected: selectedCategoryId == category.id,
          onTap: () => onCategorySelected(category),
        )),
      ],
    );
  }
}
