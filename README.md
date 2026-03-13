# Flutter Work Test - Создание заказа

Тестовое задание: экран создания заказа с обработкой состояний.

## 📋 Содержание
- [Базовые требования](#базовые-требования)
- [Что сделано](#что-сделано)
- [Запуск проекта](#запуск-проекта)
- [Стек технологий](#стек-технологий)

## Базовые требования

**Эндпоинт:** `POST /api/orders`
- Принимает: `userId` (int), `serviceId` (int)
- Возвращает: `order_id` (int), `status` (string), `payment_url` (string|null)

**Функциональные требования:**
1. Модель `Order` с методом `fromJson`
2. Кастомное исключение `ApiException`
3. Метод `Future<Order> createOrder` с:
   - async/await
   - обработкой статуса 200
   - обработкой статусов 400+
   - обработкой отсутствия интернета
   - timeout 10 секунд
   - выбрасыванием `ApiException` при ошибке
4. `OrderController` с состояниями: initial, loading, success, error
5. Один экран с:
   - кнопкой "Создать заказ"
   - индикатором загрузки
   - отображением ошибки
   - блокировкой кнопки во время запроса
   - повторной попыткой после ошибки

## Что сделано

### 1. Clean Architecture
Разделение на слои `data/domain/presentation` для масштабируемости и тестируемости.

### 2. Dependency Injection (GetIt)
Гибкое переключение между моком и реальным API без правки кода:
```dart
await init(useMock: true);  // мок-сервер
await init(useMock: false); // реальный API
```
### 3. Проверка интернета
`NetworkStatus` проверяет соединение до запроса, чтобы не ждать таймаут.

### 4. Тема и константы
`AppColors`, `AppGradients`, `Dimensions` - единый стиль во всем приложении.

### 5. Управление состоянием
`flutter_bloc` (Cubit) с четкими состояниями и иммутабельностью.

### 6. Сетевой слой
`Dio` с перехватчиками, централизованной обработкой ошибок и таймаутами.

## Запуск проекта

### Настройка API
В файле `lib/core/network/api_config.dart` укажите ваш базовый URL:

```dart
class ApiConfig {
  static const String baseUrl = 'https://your-server.com'; 
```
в `lib/main.dart` укажите 
```dart
// Для мок-сервера (тестирование без бэкенда)
await init(useMock: true);

// Для реального API (с вашим сервером)
await init(useMock: false);
```

### Стек технологий
Flutter 3.x

flutter_bloc (Cubit)

Dio (сетевые запросы)

connectivity_plus (статус сети)

GetIt (DI)
