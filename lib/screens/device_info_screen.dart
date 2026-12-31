import 'package:flutter/material.dart';
import '../services/device_info_service.dart';

class DeviceInfoScreen extends StatefulWidget {
  const DeviceInfoScreen({super.key});

  @override
  State<DeviceInfoScreen> createState() => _DeviceInfoScreenState();
}

class _DeviceInfoScreenState extends State<DeviceInfoScreen> {
  final DeviceInfoService _service = DeviceInfoService();

  String _batteryLevel = 'لم يتم القراءة بعد';
  Map<String, String>? _deviceInfo;
  String? _errorMessage;
  bool _isLoadingBattery = false;
  bool _isLoadingInfo = false;

  String _translateValue(String? value) {
    switch (value) {
      case 'Charging':
        return 'جاري الشحن';
      case 'Full':
        return 'ممتلئ';
      case 'Not charging':
        return 'غير متصل بالشاحن';
      case 'Good':
        return 'جيدة';
      case 'Overheat':
        return 'حرارة مرتفعة';
      case 'Dead':
        return 'تالفة';
      case 'Over Voltage':
        return 'جهد مرتفع';
      case 'Cold':
        return 'باردة';
      case 'Unavailable':
        return 'غير متاح';
      case 'Unknown':
      case null:
        return 'غير معروف';
      default:
        return value;
    }
  }

  Future<void> _loadBatteryLevel() async {
    setState(() {
      _isLoadingBattery = true;
      _errorMessage = null;
    });

    try {
      final level = await _service.getBatteryLevel();
      if (!mounted) return;
      setState(() {
        _batteryLevel = '$level%';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _batteryLevel = 'خطأ';
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingBattery = false;
        });
      }
    }
  }

  Future<void> _loadDeviceInfo() async {
    setState(() {
      _isLoadingInfo = true;
      _errorMessage = null;
    });

    try {
      final info = await _service.getDeviceInfo();
      if (!mounted) return;
      setState(() {
        _deviceInfo = info;
        if (info['batteryLevel'] != null) {
          _batteryLevel = _translateValue(info['batteryLevel']);
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingInfo = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('معلومات الجهاز (Platform Channel)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildBatteryCard(),
            const SizedBox(height: 16),
            _buildActionButtons(),
            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              _buildErrorCard(_errorMessage!),
            ],
            if (_deviceInfo != null) ...[
              const SizedBox(height: 20),
              _buildInfoSection('الجهاز والنظام', [
                _InfoRow('اسم الجهاز', _deviceInfo!['deviceName'] ?? '-'),
                _InfoRow('الموديل', _deviceInfo!['model'] ?? '-'),
                _InfoRow('الشركة المصنعة', _deviceInfo!['manufacturer'] ?? '-'),
                _InfoRow('إصدار النظام', _deviceInfo!['androidVersion'] ?? '-'),
                _InfoRow('مستوى SDK', _deviceInfo!['sdkVersion'] ?? '-'),
                _InfoRow('الذاكرة العشوائية (RAM)', _deviceInfo!['ram'] ?? '-'),
              ]),
              const SizedBox(height: 12),
              _buildInfoSection('العتاد والمعالج', [
                _InfoRow('المعالج / العتاد', _deviceInfo!['hardware'] ?? '-'),
                _InfoRow('المعماريات المدعومة', _deviceInfo!['supportedAbis'] ?? '-'),
              ]),
              const SizedBox(height: 12),
              _buildInfoSection('البطارية', [
                _InfoRow('نسبة البطارية', _translateValue(_deviceInfo!['batteryLevel'])),
                _InfoRow('حالة الشحن', _translateValue(_deviceInfo!['chargingStatus'])),
                _InfoRow('صحة البطارية', _translateValue(_deviceInfo!['batteryHealth'])),
              ]),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBatteryCard() {
    return Card(
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const Icon(Icons.battery_charging_full, size: 48, color: Colors.blue),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'نسبة البطارية',
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _batteryLevel,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          key: const Key('get_battery_button'),
          onPressed: _isLoadingBattery ? null : _loadBatteryLevel,
          icon: _isLoadingBattery
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.battery_std),
          label: const Text('قراءة نسبة البطارية'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          key: const Key('get_device_info_button'),
          onPressed: _isLoadingInfo ? null : _loadDeviceInfo,
          icon: _isLoadingInfo
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.perm_device_information),
          label: const Text('عرض معلومات الجهاز'),
        ),
      ],
    );
  }

  Widget _buildErrorCard(String message) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.red),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(String title, List<_InfoRow> rows) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const Divider(),
            ...rows.map(
              (row) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      row.label,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        row.value,
                        textAlign: TextAlign.end,
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);
}
