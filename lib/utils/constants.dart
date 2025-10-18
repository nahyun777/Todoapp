import 'package:flutter/material.dart';

class AppConstants {
  // 앱 정보
  static const String appName = 'Todo App';
  static const String appVersion = '1.0.0';

  // 아이보리 색상 팔레트
  static const Color primaryColor = Color(0xFFD4B896); // 아이보리 베이지
  static const Color secondaryColor = Color(0xFFE8D5B7); // 연한 아이보리
  static const Color successColor = Color(0xFFA8C8A8); // 민트 그린
  static const Color warningColor = Color(0xFFF4D1AE); // 피치
  static const Color errorColor = Color(0xFFE8A87C); // 코랄
  static const Color backgroundColor = Color(0xFFFEFCF8); // 크림 화이트
  static const Color surfaceColor = Color(0xFFFFFFFF); // 순백색
  static const Color accentColor = Color(0xFFC8A882); // 골드 베이지
  static const Color softPink = Color(0xFFF5E6E6); // 소프트 핑크
  static const Color softBlue = Color(0xFFE6F3F5); // 소프트 블루

  // 텍스트 색상
  static const Color textPrimaryColor = Color(0xFF5D4E37); // 따뜻한 브라운
  static const Color textSecondaryColor = Color(0xFF8B7D6B); // 소프트 브라운
  static const Color textHintColor = Color(0xFFB8A896); // 라이트 브라운

  // 간격
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // 아이콘 크기
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;

  // 폰트 크기
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 18.0;
  static const double fontSizeXXLarge = 20.0;
  static const double fontSizeTitle = 24.0;

  // 애니메이션 지속 시간
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration shortAnimationDuration = Duration(milliseconds: 150);

  // 데이터베이스
  static const String databaseName = 'todo_app.db';
  static const int databaseVersion = 1;

  // 기본 카테고리 색상
  static const List<String> defaultCategoryColors = [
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

  // 우선순위
  static const int priorityLow = 1;
  static const int priorityMedium = 2;
  static const int priorityHigh = 3;

  // 페이지 제한
  static const int itemsPerPage = 20;

  // 검색 최소 길이
  static const int minSearchLength = 1;

  // 날짜 형식
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String displayDateFormat = 'MM월 dd일';
  static const String displayDateTimeFormat = 'MM월 dd일 HH:mm';
}

class AppStrings {
  // 일반
  static const String appName = 'Todo App';
  static const String loading = '로딩 중...';
  static const String error = '오류가 발생했습니다';
  static const String success = '성공';
  static const String cancel = '취소';
  static const String save = '저장';
  static const String delete = '삭제';
  static const String edit = '수정';
  static const String add = '추가';
  static const String confirm = '확인';
  static const String yes = '예';
  static const String no = '아니오';

  // 할 일 관련
  static const String addTodo = '할 일 추가';
  static const String editTodo = '할 일 수정';
  static const String todoTitle = '제목';
  static const String todoDescription = '설명';
  static const String todoPriority = '우선순위';
  static const String todoCategory = '카테고리';
  static const String todoDueDate = '마감일';
  static const String deleteTodoConfirm = '이 할 일을 삭제하시겠습니까?';
  static const String deleteAllTodosConfirm = '모든 할 일을 삭제하시겠습니까?';
  static const String deleteCompletedTodosConfirm = '완료된 할 일을 모두 삭제하시겠습니까?';

  // 카테고리 관련
  static const String addCategory = '카테고리 추가';
  static const String editCategory = '카테고리 수정';
  static const String categoryName = '카테고리 이름';
  static const String categoryColor = '색상';
  static const String deleteCategoryConfirm = '이 카테고리를 삭제하시겠습니까?';
  static const String categoryExists = '이미 존재하는 카테고리입니다';

  // 필터 및 정렬
  static const String all = '전체';
  static const String completed = '완료됨';
  static const String pending = '대기중';
  static const String search = '검색';
  static const String sort = '정렬';
  static const String filter = '필터';

  // 우선순위
  static const String priorityLow = '낮음';
  static const String priorityMedium = '보통';
  static const String priorityHigh = '높음';

  // 통계
  static const String totalTodos = '전체 할 일';
  static const String completedTodos = '완료된 할 일';
  static const String pendingTodos = '대기중인 할 일';
  static const String completionRate = '완료율';

  // 설정
  static const String settings = '설정';
  static const String theme = '테마';
  static const String lightTheme = '라이트';
  static const String darkTheme = '다크';
  static const String dataManagement = '데이터 관리';
  static const String exportData = '데이터 내보내기';
  static const String importData = '데이터 가져오기';
  static const String clearAllData = '모든 데이터 삭제';
  static const String about = '앱 정보';
  static const String version = '버전';

  // 오류 메시지
  static const String titleRequired = '제목을 입력해주세요';
  static const String categoryNameRequired = '카테고리 이름을 입력해주세요';
  static const String databaseError = '데이터베이스 오류가 발생했습니다';
  static const String networkError = '네트워크 오류가 발생했습니다';
  static const String unknownError = '알 수 없는 오류가 발생했습니다';
}
