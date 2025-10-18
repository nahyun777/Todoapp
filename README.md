# Todo App 기획서

## 📱 프로젝트 개요
Flutter를 사용하여 개발하는 간단하고 직관적인 할 일 관리 앱입니다.

## 🎯 주요 기능

### 1. 기본 CRUD 기능
- **할 일 추가**: 새로운 할 일을 입력하고 저장
- **할 일 조회**: 저장된 할 일 목록을 시간순으로 표시
- **할 일 수정**: 기존 할 일의 내용 수정
- **할 일 삭제**: 완료된 할 일 또는 불필요한 할 일 삭제

### 2. 할 일 상태 관리
- **완료/미완료 토글**: 체크박스를 통한 간편한 상태 변경
- **우선순위 설정**: 높음/보통/낮음 3단계 우선순위
- **마감일 설정**: 날짜 선택기를 통한 마감일 지정

### 3. 카테고리 및 필터링
- **카테고리 분류**: 업무, 개인, 쇼핑, 건강 등 카테고리별 분류
- **필터링 기능**: 
  - 전체 보기
  - 완료된 할 일만 보기
  - 미완료 할 일만 보기
  - 카테고리별 필터링
  - 우선순위별 필터링

### 4. 검색 및 정렬
- **검색 기능**: 할 일 내용으로 실시간 검색
- **정렬 옵션**:
  - 생성일 순 (최신순/오래된순)
  - 마감일 순
  - 우선순위 순
  - 알파벳 순

## 🎨 UI/UX 디자인

### 1. 메인 화면
- **앱바**: 앱 제목, 검색 아이콘, 필터 아이콘
- **할 일 목록**: 
  - 체크박스 + 할 일 내용 + 우선순위 표시
  - 카테고리 태그
  - 마감일 표시
- **플로팅 액션 버튼**: 새 할 일 추가

### 2. 할 일 추가/수정 화면
- **제목 입력**: 할 일의 제목
- **상세 설명**: 추가적인 메모나 설명
- **카테고리 선택**: 드롭다운 또는 칩 선택
- **우선순위 설정**: 라디오 버튼 또는 슬라이더
- **마감일 선택**: 날짜 선택기
- **저장/취소 버튼**

### 3. 설정 화면
- **앱 정보**
- **데이터 관리**: 전체 삭제, 데이터 내보내기
- **테마 설정**: 라이트/다크 모드

## 🛠 기술 스택

### Frontend
- **Flutter**: 크로스 플랫폼 모바일 앱 개발
- **Dart**: 프로그래밍 언어

### 상태 관리
- **Provider**: 상태 관리 솔루션
- **ChangeNotifier**: 상태 변경 알림

### 데이터 저장
- **SQLite**: 로컬 데이터베이스
- **sqflite**: Flutter SQLite 플러그인

### UI 라이브러리
- **Material Design**: 구글의 디자인 시스템
- **Cupertino**: iOS 스타일 컴포넌트 (선택사항)

## 📁 프로젝트 구조

```
lib/
├── main.dart                 # 앱 진입점
├── models/                   # 데이터 모델
│   ├── todo.dart            # 할 일 모델
│   └── category.dart        # 카테고리 모델
├── providers/               # 상태 관리
│   ├── todo_provider.dart   # 할 일 상태 관리
│   └── category_provider.dart # 카테고리 상태 관리
├── screens/                 # 화면
│   ├── home_screen.dart     # 메인 화면
│   ├── add_todo_screen.dart # 할 일 추가/수정
│   └── settings_screen.dart # 설정 화면
├── widgets/                 # 재사용 가능한 위젯
│   ├── todo_item.dart       # 할 일 아이템 위젯
│   ├── category_chip.dart   # 카테고리 칩
│   └── priority_indicator.dart # 우선순위 표시기
├── services/                # 서비스 레이어
│   ├── database_service.dart # 데이터베이스 서비스
│   └── notification_service.dart # 알림 서비스
└── utils/                   # 유틸리티
    ├── constants.dart       # 상수 정의
    └── helpers.dart         # 헬퍼 함수
```

## 🗄 데이터베이스 스키마

### todos 테이블
```sql
CREATE TABLE todos (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  description TEXT,
  category_id INTEGER,
  priority INTEGER DEFAULT 1, -- 1: 낮음, 2: 보통, 3: 높음
  is_completed INTEGER DEFAULT 0, -- 0: 미완료, 1: 완료
  due_date TEXT, -- ISO 8601 형식
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  FOREIGN KEY (category_id) REFERENCES categories (id)
);
```

### categories 테이블
```sql
CREATE TABLE categories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL UNIQUE,
  color TEXT NOT NULL, -- 헥스 컬러 코드
  created_at TEXT NOT NULL
);
```

## 🚀 개발 단계

### Phase 1: 기본 기능 (1-2주)
- [ ] 프로젝트 설정 및 의존성 추가
- [ ] 데이터베이스 스키마 생성
- [ ] 기본 CRUD 기능 구현
- [ ] 메인 화면 UI 구성

### Phase 2: 고급 기능 (1-2주)
- [ ] 카테고리 관리 기능
- [ ] 우선순위 및 마감일 설정
- [ ] 검색 및 필터링 기능
- [ ] 정렬 기능

### Phase 3: UI/UX 개선 (1주)
- [ ] 애니메이션 추가
- [ ] 다크 모드 지원
- [ ] 접근성 개선
- [ ] 성능 최적화

### Phase 4: 추가 기능 (선택사항)
- [ ] 알림 기능
- [ ] 데이터 내보내기/가져오기
- [ ] 위젯 지원
- [ ] 클라우드 동기화

## 📱 지원 플랫폼
- **Android**: API 21 (Android 5.0) 이상
- **iOS**: iOS 11.0 이상
- **Web**: 최신 브라우저 지원

## 🎨 디자인 가이드라인

### 컬러 팔레트
- **Primary**: #2196F3 (Blue)
- **Secondary**: #FF9800 (Orange)
- **Success**: #4CAF50 (Green)
- **Warning**: #FFC107 (Amber)
- **Error**: #F44336 (Red)
- **Background**: #FAFAFA (Light Gray)
- **Surface**: #FFFFFF (White)

### 타이포그래피
- **Headline**: 24sp, Bold
- **Title**: 20sp, Medium
- **Body**: 16sp, Regular
- **Caption**: 12sp, Regular

## 📋 체크리스트

### 필수 기능
- [x] 프로젝트 기획 완료
- [ ] 기본 CRUD 구현
- [ ] UI/UX 디자인
- [ ] 데이터베이스 연동
- [ ] 상태 관리 구현

### 선택 기능
- [ ] 알림 시스템
- [ ] 다크 모드
- [ ] 애니메이션
- [ ] 위젯 지원

## 🔧 개발 환경 설정

### 필요 도구
- Flutter SDK (3.0 이상)
- Dart SDK
- Android Studio / VS Code
- Android SDK (Android 개발용)
- Xcode (iOS 개발용)

### 의존성 패키지
```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0
  provider: ^6.1.1
  intl: ^0.18.1
  shared_preferences: ^2.2.2
```

## 📝 참고사항
- 사용자 경험을 최우선으로 고려
- 성능과 메모리 사용량 최적화
- 접근성 가이드라인 준수
- 코드 가독성과 유지보수성 고려
