Проблема 1: Unnecessary Widget Rebuilds

Де знайдено

Catalog Screen (AppBar + список товарів)

Симптоми

* При додаванні товару в кошик перебудовувався майже весь екран
* Зайві rebuild-и UI
* Зниження продуктивності при частих оновленнях

Причина

Використання:

```dart
context.watch<CartService>()
```

на високому рівні `build()`.

Це призводило до того, що будь-яка зміна в CartService викликала rebuild всього екрану.

Виправлення

Було замінено на локальне прослуховування через `Consumer`:

```dart
Consumer<CartService>(
  builder: (context, cart, _) {
    return Text('Items: ${cart.itemCount}');
  },
)
```

Також:

* додано `const` для статичних віджетів
* обмежено область rebuild

Результат

* Зменшилась кількість rebuild-ів
* Покращилась плавність UI
* Менше навантаження на framework


Проблема 2: Heavy Computations in build()

Де знайдено

Catalog Screen (список продуктів)

Симптоми

* Підвисання при прокрутці списку
* Дропи кадрів у DevTools
* Зайві обчислення при кожному rebuild

Причина

Сортування списку продуктів виконувалось у методі `build()`:

```dart
final sortedProducts = List<Product>.from(products)
  ..sort((a, b) => a.title.compareTo(b.title));
```

Це означало, що при кожному rebuild:

* створюється новий список
* виконується сортування

Виправлення

Обчислення перенесено в `initState()`:

```dart
late List<Product> sortedProducts;

@override
void initState() {
  super.initState();

  sortedProducts = List<Product>.from(products)
    ..sort((a, b) => a.title.compareTo(b.title));
}
```

Результат

* Значно зменшено навантаження на UI thread
* Зникли лаги при скролі
* Стабільні FPS

Coverage Report
Команди

```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```