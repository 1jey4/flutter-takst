import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_management_app/services/device_info_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = DeviceInfoService.channel;

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  group('Lab 9&10 Assignment #2 - DeviceInfoService Platform Channel Tests', () {
    test('getBatteryLevel returns battery percentage from native channel',
        () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'getBatteryLevel') {
          return 82;
        }
        return null;
      });

      final service = DeviceInfoService();
      expect(await service.getBatteryLevel(), 82);
    });

    test('getDeviceInfo returns device info map from native channel', () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'getDeviceInfo') {
          return {
            'deviceName': 'Pixel 8',
            'model': 'Pixel 8',
            'manufacturer': 'Google',
            'androidVersion': 'Android 14',
            'batteryLevel': '82%',
          };
        }
        return null;
      });

      final service = DeviceInfoService();
      final info = await service.getDeviceInfo();
      expect(info['manufacturer'], 'Google');
      expect(info['androidVersion'], 'Android 14');
      expect(info['batteryLevel'], '82%');
    });

    test('getBatteryLevel handles PlatformException gracefully', () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
        throw PlatformException(
          code: 'UNAVAILABLE',
          message: 'Battery level unavailable',
        );
      });

      final service = DeviceInfoService();
      expect(
        () => service.getBatteryLevel(),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('Battery level unavailable'),
          ),
        ),
      );
    });
  });
}
