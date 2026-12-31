import 'package:flutter/services.dart';

class DeviceInfoService {
  static const MethodChannel channel = MethodChannel(
    'com.example.task_management_app/device_info',
  );

  /// قراءة نسبة البطارية عبر Platform Channel
  Future<int> getBatteryLevel() async {
    try {
      final int? level = await channel.invokeMethod<int>('getBatteryLevel');
      if (level == null) {
        throw Exception('تعذر الحصول على نسبة البطارية.');
      }
      return level;
    } on PlatformException catch (e) {
      throw Exception(
        e.message ?? 'فشلت قراءة نسبة البطارية (${e.code}).',
      );
    } on MissingPluginException {
      throw Exception(
        'قناة المنصة (Platform Channel) تعمل على أجهزة ومحاكي Android و iOS فقط.',
      );
    }
  }

  /// قراءة معلومات الجهاز عبر Platform Channel
  Future<Map<String, String>> getDeviceInfo() async {
    try {
      final Map<Object?, Object?>? result =
          await channel.invokeMethod<Map<Object?, Object?>>('getDeviceInfo');
      if (result == null) {
        throw Exception('تعذر الحصول على معلومات الجهاز.');
      }
      return result.map(
        (key, value) => MapEntry(key.toString(), value?.toString() ?? 'غير معروف'),
      );
    } on PlatformException catch (e) {
      throw Exception(
        e.message ?? 'فشلت قراءة معلومات الجهاز (${e.code}).',
      );
    } on MissingPluginException {
      throw Exception(
        'قناة المنصة (Platform Channel) تعمل على أجهزة ومحاكي Android و iOS فقط.',
      );
    }
  }
}
