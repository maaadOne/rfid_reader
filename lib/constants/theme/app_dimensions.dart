import 'package:get/get.dart';

class AppDimensions {
  // Базовая ширина для мобильных устройств (стандартная ширина Android-телефона)
  static const double _designScreenWidth = 360.0;

  // Базовая ширина для стандартного экрана считывателя (можно настроить)
  static const double _designReaderWidth = 480.0;

  // Выбираем ширину, которая лучше всего подходит для текущего устройства
  // Если устройство очень широкое (планшет/веб), используем базовую ширину телефона.
  // Это гарантирует, что коэффициенты масштабирования не будут слишком большими.
  static double get _baseWidth {
    if (Get.context == null) return _designScreenWidth;

    // Если устройство - считыватель (ширина 480-700), используем базовую ширину считывателя
    if (Get.width >= 450 && Get.width < 800) {
      return _designReaderWidth;
    }
    // Иначе используем стандартную ширину телефона
    return _designScreenWidth;
  }

  // Фактическая ширина экрана (Get.width)
  static double get screenWidth {
    return Get.context != null ? Get.width : _designScreenWidth;
  }

  // Фактическая высота экрана (Get.height)
  static double get screenHeight {
    return Get.context != null ? Get.height : _designScreenWidth;
  }

  // Коэффициент масштабирования, основанный на сравнении текущей ширины с базовой.
  // Мы используем .clamp(0.8, 1.25) для предотвращения слишком сильного сжатия/растяжения
  // на экстремально маленьких или больших устройствах.
  static double get _scaleFactor {
    double factor = screenWidth / _baseWidth;
    // Ограничиваем масштабирование, чтобы избежать слишком мелкого или огромного текста.
    return factor.clamp(0.8, 1.25);
  }
}

class FontSizes {
  static const double _baseDefault = 16.0;

  static double get extraSmall =>
      (_baseDefault - 6.0) * AppDimensions._scaleFactor; // Approx 10 * factor
  static double get small =>
      (_baseDefault - 4.0) * AppDimensions._scaleFactor; // Approx 12 * factor
  static double get regular =>
      _baseDefault * AppDimensions._scaleFactor; // Approx 16 * factor
  static double get medium =>
      (_baseDefault + 2.0) * AppDimensions._scaleFactor; // Approx 18 * factor
  static double get large =>
      (_baseDefault + 6.0) * AppDimensions._scaleFactor; // Approx 22 * factor
  static double get extraLarge =>
      (_baseDefault + 12.0) * AppDimensions._scaleFactor; // Approx 28 * factor
}

class AppSpacing {
  static const double _baseUnit = 8.0;

  static double get extraSmall =>
      (_baseUnit * 0.5) * AppDimensions._scaleFactor; // 4 * factor
  static double get small =>
      _baseUnit * AppDimensions._scaleFactor; // 8 * factor
  static double get medium =>
      (_baseUnit * 1.5) * AppDimensions._scaleFactor; // 12 * factor
  static double get large =>
      (_baseUnit * 2.0) * AppDimensions._scaleFactor; // 16 * factor
  static double get extraLarge =>
      (_baseUnit * 3.0) * AppDimensions._scaleFactor; // 24 * factor
  static double get huge =>
      (_baseUnit * 4.0) * AppDimensions._scaleFactor; // 32 * factor
}

class AppBorders {
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
}

class AppLayouts {
  // Example for a standard desktop sidebar width (fixed or breakpoint-dependent)
  static const double sidebarWidth = 280.0;

  // Example breakpoint constant
  static const double tabletBreakpoint = 850.0;
}
