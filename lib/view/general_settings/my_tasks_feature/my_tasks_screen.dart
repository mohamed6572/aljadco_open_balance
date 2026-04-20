import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/utils.dart';
import 'cubit/my_tasks_cubit.dart';
import 'cubit/my_tasks_state.dart';
import 'widgets/complete_task_dialog.dart';

class MyTasksScreen extends StatefulWidget {
  const MyTasksScreen({super.key});

  @override
  State<MyTasksScreen> createState() => _MyTasksScreenState();
}

class _MyTasksScreenState extends State<MyTasksScreen> {
  final Color primaryDark = const Color(0xFF1A1A29);
  final Color secondaryDark = const Color(0xFF242435);
  final Color accentColor = const Color(0xFF00B4D8);

  @override
  void initState() {
    super.initState();
    MyTasksCubit.get(context).getMyTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: Utils.appBar(title: 'مهامي', context: context),
      body: BlocBuilder<MyTasksCubit, MyTasksState>(
        builder: (context, state) {
          if (state is MyTasksLoading) return const Center(child: CircularProgressIndicator());

          final tasks = (state is MyTasksSuccess) ? state.tasks : [];

          return Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderActions(),
                SizedBox(height: 16.h),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // إذا كان عرض الشاشة أصغر من 600 بيكسل (موبايل)
                      if (constraints.maxWidth < 600) {
                        return _buildMobileList(tasks);
                      } else {
                        // تابلت أو ديسكتوب
                        return _buildDesktopTable(tasks);
                      }
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // --- 1. تصميم الموبايل (Cards) ---
  Widget _buildMobileList(List tasks) {
    if (tasks.isEmpty) return _buildEmptyState();
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Container(
          margin: EdgeInsets.only(bottom: 12.h),
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: secondaryDark,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(task.title ?? '',
                        style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                  _buildStatusChip(task.status),
                ],
              ),
              const Divider(color: Colors.grey, height: 24),
              _buildMobileRow(Icons.category_outlined, "نوع الكيان", task.entityType ?? '-'),
              _buildMobileRow(Icons.calendar_today_outlined, "تاريخ الإنشاء", _formatDateTime(task.createdDate)),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(child: _buildMobileButton("فتح", Icons.open_in_new, Colors.blueGrey, () {})),
                  SizedBox(width: 10.w),
                  Expanded(child: _buildMobileButton("إكمال المهمة", Icons.check_circle, accentColor, () => _showCompleteDialog(task))),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  // --- 2. تصميم التابلت والديسكتوب (Table) ---
  Widget _buildDesktopTable(List tasks) {
    return Container(
      decoration: BoxDecoration(
        color: secondaryDark,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey),
      ),
      child: Column(
        children: [
          _buildTableHeader(),
          Expanded(
            child: tasks.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
              itemCount: tasks.length,
              separatorBuilder: (context, index) => const Divider(color: Colors.grey, height: 1),
              itemBuilder: (context, index) => _buildTaskRow(tasks[index]),
            ),
          ),
        ],
      ),
    );
  }

  // مكوّنات فرعية مساعدة
  Widget _buildMobileRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          Icon(icon, size: 14.sp, color: accentColor),
          SizedBox(width: 8.w),
          Text("$label: ", style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(value, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildMobileButton(String label, IconData icon, Color color, VoidCallback onTap) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withOpacity(0.2),
        foregroundColor: color,
        side: BorderSide(color: color.withOpacity(0.5)),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),
      onPressed: onTap,
      icon: Icon(icon, size: 16.sp),
      label: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }

  // (نفس الويدجتس السابقة للـ Table مع تعديلات بسيطة للـ Desktop)
  Widget _buildTableHeader() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 16.w),
      color: const Color(0xFF2D2D44),
      child: Row(
        children: const [
          Expanded(flex: 3, child: Text('العنوان', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
          Expanded(flex: 2, child: Text('نوع الكيان', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
          Expanded(flex: 2, child: Text('الحالة', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
          Expanded(flex: 2, child: Text('تاريخ الإنشاء', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
          Expanded(flex: 2, child: Text('العمليات', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
        ],
      ),
    );
  }

  Widget _buildTaskRow(dynamic task) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(task.title ?? '-', style: const TextStyle(color: Colors.black))),
          Expanded(flex: 2, child: Text(task.entityType ?? '-', style: const TextStyle(color: Colors.grey), textAlign: TextAlign.center)),
          Expanded(flex: 2, child: _buildStatusChip(task.status)),
          Expanded(flex: 2, child: Text(_formatDateTime(task.createdDate), style: const TextStyle(color: Colors.grey, fontSize: 12), textAlign: TextAlign.center)),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: const Icon(Icons.open_in_new, color: Colors.blueAccent), onPressed: () {}),
                IconButton(icon: const Icon(Icons.check_circle_outline, color: Colors.greenAccent), onPressed: () => _showCompleteDialog(task)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // أدوات عامة
  Widget _buildStatusChip(String? status) {
    Color color = status == 'جديد' ? Colors.orange : Colors.green;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.5))),
      child: Text(status ?? 'غير محدد', style: TextStyle(color: color, fontSize: 11.sp, fontWeight: FontWeight.bold)),
    );
  }

  String _formatDateTime(String? dateStr) {
    if (dateStr == null) return '-';
    final date = DateTime.tryParse(dateStr) ?? DateTime.now();
    return DateFormat('yyyy/MM/dd HH:mm').format(date);
  }

  Widget _buildEmptyState() => const Center(child: Text('لا توجد مهام', style: TextStyle(color: Colors.grey)));

  Widget _buildHeaderActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('قائمة المهام', style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
        IconButton(onPressed: () => MyTasksCubit.get(context).getMyTasks(), icon: Icon(Icons.refresh, color: accentColor)),
      ],
    );
  }

  void _showCompleteDialog(dynamic task) {
    showDialog(context: context, builder: (context) => CompleteTaskDialog(onConfirm: (action, notes) {
      MyTasksCubit.get(context).completeTask(taskId: task.id ?? 0, action: action, notes: notes);
    }));
  }
}