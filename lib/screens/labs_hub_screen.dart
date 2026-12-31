import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/database/app_database.dart';
import '../features/notes/presentation/pages/notes_page.dart';
import '../features/riverpod_tasks/pages/riverpod_tasks_page.dart';
import '../features/students/presentation/bloc/student_cubit.dart';
import '../features/students/presentation/pages/students_page.dart';
import '../features/tasks/presentation/bloc/task_bloc.dart';
import '../features/tasks/presentation/pages/tasks_page.dart';
import 'animated_welcome_screen.dart';
import 'auth_gate_screen.dart';
import 'device_info_screen.dart';
import 'task_screen.dart';

class LabsHubScreen extends StatelessWidget {
  final AppDatabase database;
  final TaskBloc Function() createTaskBloc;
  final StudentCubit Function() createStudentCubit;

  const LabsHubScreen({
    super.key,
    required this.database,
    required this.createTaskBloc,
    required this.createStudentCubit,
  });

  @override
  Widget build(BuildContext context) {
    final items = <_LabCardData>[
      _LabCardData(
        labTag: 'المعمل 1 و 2 • التكليف الأول',
        title: 'نظام إدارة الطلاب',
        subtitle: 'المعمارية النظيفة (Entity، Model، UseCases، Cubit)',
        icon: Icons.school_rounded,
        color: Colors.indigo,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => BlocProvider(
              create: (_) => createStudentCubit(),
              child: const StudentsPage(),
            ),
          ),
        ),
      ),
      _LabCardData(
        labTag: 'المعمل 3 و 4 • التكليف الأول',
        title: 'إدارة المهام باستخدام Riverpod',
        subtitle: 'إضافة، إكمال، حذف، التحميل، الأخطاء، والقائمة الفارغة',
        icon: Icons.checklist_rtl_rounded,
        color: Colors.teal,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const RiverpodTasksPage()),
        ),
      ),
      _LabCardData(
        labTag: 'المعمل 5 و 6 • التكليف الأول',
        title: 'تطبيق الملاحظات (SQLite و Drift)',
        subtitle: 'حفظ محلي دائم للملاحظات مع تحديث فوري للواجهة',
        icon: Icons.note_alt_rounded,
        color: Colors.amber.shade800,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => NotesPage(database: database)),
        ),
      ),
      _LabCardData(
        labTag: 'المعمل 5 و 6 (الثاني) • المعمل 7 و 8 (الأول)',
        title: 'تسجيل الدخول ومهام Firestore السحابية',
        subtitle: 'إنشاء حساب، تسجيل دخول، خروج، ومهام فورية لكل مستخدم',
        icon: Icons.cloud_sync_rounded,
        color: Colors.deepOrange,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const AuthGateScreen()),
        ),
      ),
      _LabCardData(
        labTag: 'المعمل 7 و 8 • التكليف الثاني',
        title: 'الشاشة الترحيبية المتحركة',
        subtitle: 'حركات الدوران والشفافية والانزلاق مع زر إعادة التشغيل',
        icon: Icons.animation_rounded,
        color: Colors.purple,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const AnimatedWelcomeScreen()),
        ),
      ),
      _LabCardData(
        key: const Key('open_task_screen_btn'),
        labTag: 'المعمل 9 و 10 • التكليف الأول',
        title: 'إدارة المهام (شاشة الاختبارات)',
        subtitle: 'شاشة مغطاة باختبارات الواجهة واختبار التكامل',
        icon: Icons.fact_check_rounded,
        color: Colors.blue,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const TaskScreen()),
        ),
      ),
      _LabCardData(
        labTag: 'المعمل 9 و 10 • التكليف الثاني',
        title: 'معلومات الجهاز والبطارية',
        subtitle: 'قراءة بيانات النظام عبر قناة المنصة (Platform Channel)',
        icon: Icons.perm_device_info_rounded,
        color: Colors.green.shade700,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const DeviceInfoScreen()),
        ),
      ),
      _LabCardData(
        labTag: 'المشروع الأساسي • BLoC + SQLite',
        title: 'إدارة المهام المحلية (BLoC + Drift)',
        subtitle: 'إدارة المهام بالمعمارية النظيفة مع قاعدة بيانات محلية',
        icon: Icons.storage_rounded,
        color: Colors.blueGrey,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => BlocProvider(
              create: (_) => createTaskBloc(),
              child: const TasksPage(),
            ),
          ),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('تكاليف برمجة تطبيقات الموبايل'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            key: item.key,
            elevation: 1.5,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: item.color.withValues(alpha: 0.14),
                child: Icon(item.icon, color: item.color),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.labTag,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: item.color,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(item.subtitle),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: item.onTap,
            ),
          );
        },
      ),
    );
  }
}

class _LabCardData {
  final Key? key;
  final String labTag;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _LabCardData({
    this.key,
    required this.labTag,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
