[![Flutter CI](https://github.com/katsemir/f1utter12_3/actions/workflows/flutter_ci.yml/badge.svg)](https://github.com/katsemir/f1utter12_3/actions/workflows/flutter_ci.yml)

Практична робота 12.3 Варіант 1
Структура
```text
.github/
  workflows/
    flutter_ci.yml
lib/
  models/
  services/
  screens/
  widgets/
test/
coverage/
PERFORMANCE_REPORT.md
README.md
```

Запуск локально
```bash
flutter pub get
flutter run
```

Перевірка якості локально
```bash
dart format .
flutter analyze
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

