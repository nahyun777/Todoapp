import 'package:intl/intl.dart';

class DateHelper {
  // 날짜를 문자열로 포맷팅
  static String formatDate(DateTime date, {String pattern = 'yyyy-MM-dd'}) {
    return DateFormat(pattern).format(date);
  }

  // 날짜를 표시용 문자열로 포맷팅
  static String formatDisplayDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetDate = DateTime(date.year, date.month, date.day);
    
    if (targetDate == today) {
      return '오늘';
    } else if (targetDate == today.add(const Duration(days: 1))) {
      return '내일';
    } else if (targetDate == today.subtract(const Duration(days: 1))) {
      return '어제';
    } else {
      return DateFormat('MM월 dd일').format(date);
    }
  }

  // 상대적 시간 표시 (예: 3일 전, 2시간 후)
  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now);
    
    if (difference.inDays < 0) {
      final days = -difference.inDays;
      return '$days일 전';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}일 후';
    } else if (difference.inHours < 0) {
      final hours = -difference.inHours;
      return '$hours시간 전';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}시간 후';
    } else if (difference.inMinutes < 0) {
      final minutes = -difference.inMinutes;
      return '$minutes분 전';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}분 후';
    } else {
      return '방금 전';
    }
  }

  // 마감일 색상 결정
  static String getDueDateColor(DateTime dueDate) {
    final now = DateTime.now();
    final difference = dueDate.difference(now).inDays;
    
    if (difference < 0) {
      return '#F44336'; // Red - 지난 날짜
    } else if (difference == 0) {
      return '#FF9800'; // Orange - 오늘
    } else if (difference <= 3) {
      return '#FFC107'; // Amber - 3일 이내
    } else {
      return '#9E9E9E'; // Grey - 나머지
    }
  }

  // 날짜가 오늘인지 확인
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && 
           date.month == now.month && 
           date.day == now.day;
  }

  // 날짜가 과거인지 확인
  static bool isPast(DateTime date) {
    final now = DateTime.now();
    return date.isBefore(now);
  }

  // 날짜가 미래인지 확인
  static bool isFuture(DateTime date) {
    final now = DateTime.now();
    return date.isAfter(now);
  }
}

class StringHelper {
  // 문자열이 비어있거나 null인지 확인
  static bool isEmpty(String? str) {
    return str == null || str.trim().isEmpty;
  }

  // 문자열이 유효한지 확인
  static bool isValid(String? str) {
    return !isEmpty(str);
  }

  // 문자열을 안전하게 자르기
  static String truncate(String str, int maxLength, {String suffix = '...'}) {
    if (str.length <= maxLength) {
      return str;
    }
    return '${str.substring(0, maxLength)}$suffix';
  }

  // 첫 글자를 대문자로 변환
  static String capitalize(String str) {
    if (str.isEmpty) return str;
    return str[0].toUpperCase() + str.substring(1).toLowerCase();
  }

  // 카멜케이스를 스네이크케이스로 변환
  static String camelToSnake(String str) {
    return str.replaceAllMapped(
      RegExp(r'[A-Z]'),
      (match) => '_${match.group(0)!.toLowerCase()}',
    );
  }

  // 스네이크케이스를 카멜케이스로 변환
  static String snakeToCamel(String str) {
    return str.split('_').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join('');
  }
}

class ValidationHelper {
  // 이메일 유효성 검사
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  // 전화번호 유효성 검사 (한국)
  static bool isValidPhoneNumber(String phone) {
    final phoneRegex = RegExp(r'^01[0-9]-?[0-9]{4}-?[0-9]{4}$');
    return phoneRegex.hasMatch(phone.replaceAll(' ', ''));
  }

  // 비밀번호 강도 검사
  static PasswordStrength getPasswordStrength(String password) {
    if (password.length < 6) return PasswordStrength.weak;
    
    int score = 0;
    if (password.length >= 8) score++;
    if (RegExp(r'[a-z]').hasMatch(password)) score++;
    if (RegExp(r'[A-Z]').hasMatch(password)) score++;
    if (RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) score++;
    
    if (score <= 2) return PasswordStrength.weak;
    if (score <= 3) return PasswordStrength.medium;
    return PasswordStrength.strong;
  }
}

enum PasswordStrength {
  weak,
  medium,
  strong,
}

class ColorHelper {
  // 헥스 색상 문자열을 Color 객체로 변환
  static int parseHexColor(String hexColor) {
    String hex = hexColor.replaceAll('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex'; // 투명도 추가
    }
    return int.parse(hex, radix: 16);
  }

  // 색상의 밝기 계산
  static double getBrightness(int color) {
    final r = (color >> 16) & 0xFF;
    final g = (color >> 8) & 0xFF;
    final b = color & 0xFF;
    return (r * 0.299 + g * 0.587 + b * 0.114) / 255;
  }

  // 텍스트 색상 결정 (배경색에 따라)
  static int getTextColor(int backgroundColor) {
    return getBrightness(backgroundColor) > 0.5 ? 0xFF000000 : 0xFFFFFFFF;
  }
}

class NumberHelper {
  // 숫자를 천 단위로 콤마 추가
  static String formatNumber(int number) {
    return NumberFormat('#,###').format(number);
  }

  // 숫자를 한국어로 변환 (예: 1 -> 일, 2 -> 이)
  static String toKoreanNumber(int number) {
    const koreanNumbers = ['영', '일', '이', '삼', '사', '오', '육', '칠', '팔', '구'];
    if (number >= 0 && number <= 9) {
      return koreanNumbers[number];
    }
    return number.toString();
  }

  // 퍼센트 계산
  static double calculatePercentage(int part, int total) {
    if (total == 0) return 0.0;
    return (part / total) * 100;
  }
}
