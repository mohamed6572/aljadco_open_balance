import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/view/home_feture/model/dashboard_model.dart' as DashModel;
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'dart:io';

import '../../../core/const/colors.dart';
import '../../../core/local_service/local_service.dart';

// نموذج البيانات الداخلي للشارت
class KeyValueModel {
  final String key;
  final num value;
  KeyValueModel(this.key, this.value);
}

class DashboardScreen extends StatefulWidget {
  final DashModel.DashboardObj? model;
  DashboardScreen({super.key, this.model});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String chartPeriod = "month";
  bool isCollapsed = true;
  TooltipBehavior tooltipBehavior = TooltipBehavior(enable: true);

  // ألوان النظام (ERP Theme)
  final Color primaryColor = AppColors.mainColor; // Deep Blue
  final Color accentColor =AppColors.selectedColor; // Cyan
  final Color bgColor = AppColors.white;

  final Map<String, List<KeyValueModel>> fakeChartData = {
    "day": List.generate(7, (i) => KeyValueModel("Day ${i + 1}", (i + 1) * 150.0)),
    "week": List.generate(4, (i) => KeyValueModel("W ${i + 1}", (i + 1) * 1200.0)),
    "month": List.generate(12, (i) => KeyValueModel("M ${i + 1}", (i + 1) * 5000.0)),
    "year": List.generate(5, (i) => KeyValueModel("${2020 + i}", (i + 1) * 25000.0)),
  };

  @override
  Widget build(BuildContext context) {
    final cardsData = widget.model?.model ?? [];
    final chartData = fakeChartData[chartPeriod]!;

    return  LayoutBuilder(
        builder: (context, constraints) {
          bool isDesktop = constraints.maxWidth > 900;
          bool isTablet = constraints.maxWidth > 600 && constraints.maxWidth <= 900;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                if (!isCollapsed) ...[
                  const SizedBox(height: 20),
                  _buildResponsiveGrid(cardsData, isDesktop, isTablet),
                  const SizedBox(height: 25),
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _buildChartCard(chartData)),
                        const SizedBox(width: 20),
                        Expanded(flex: 1, child: _buildExtraSummaryWidget()),
                      ],
                    )
                  else ...[
                    _buildChartCard(chartData),
                    const SizedBox(height: 20),
                    _buildExtraSummaryWidget(),
                  ],
                ],
              ],
            ),
          );
        },
      );
  }

  // الهيدر مع زر التصغير
  Widget _buildHeader() {
    return InkWell(
      onTap: () => setState(() => isCollapsed = !isCollapsed),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Icon(isCollapsed ? Icons.dashboard_customize_outlined : Icons.dashboard_rounded, color: primaryColor),
            const SizedBox(width: 15),
             Text(
              "${AppLocalizations.of(context)?.translate(keyString.dashboard) ?? "Dashboard"}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.black),
            ),
            const Spacer(),
            Icon(isCollapsed ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  // شبكة الكروت المرنة
  Widget _buildResponsiveGrid(List<DashModel.KeyValueModel> items, bool isDesktop, bool isTablet) {
    int crossAxisCount = isDesktop ? 4 : (isTablet ? 2 : 2);
    double aspectRatio = isDesktop ? 1.5 : 0.9;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: aspectRatio,
      ),
      itemBuilder: (context, index) {
        return _buildStatCard(
          items[index].key ?? '',
          items[index].value ?? 0,
          _getIconForIndex(index),
          _getColorForIndex(index),
        );
      },
    );
  }

  Widget _buildStatCard(String title, num value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.1), width: 1),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: color, size: 20),
              ),
              const Icon(Icons.more_vert, size: 18, color: Colors.grey),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 14, color: Colors.grey[600], fontWeight: FontWeight.w500)),
              const SizedBox(height: 5),
              FittedBox(
                child: Text(
                  value.toString(),
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D3436)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // كارت الشارت
  Widget _buildChartCard(List<KeyValueModel> items) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Revenue Analytics", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              if(Platform.isWindows || Platform.isLinux || Platform.isMacOS)
              _buildPeriodSelector(),
            ],
          ),
          const SizedBox(height: 25),
          SizedBox(
            height: 300,
            child: SfCartesianChart(
              margin: EdgeInsets.zero,
              plotAreaBorderWidth: 0,
              tooltipBehavior: tooltipBehavior,
              primaryXAxis: CategoryAxis(
                majorGridLines: const MajorGridLines(width: 0),
                axisLine: const AxisLine(width: 0),
              ),
              primaryYAxis: NumericAxis(
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
              ),
              series: <CartesianSeries>[
                AreaSeries<KeyValueModel, String>(
                  dataSource: items,
                  xValueMapper: (item, _) => item.key,
                  yValueMapper: (item, _) => item.value,
                  name: 'Sales',
                  gradient: LinearGradient(
                    colors: [primaryColor.withOpacity(0.3), primaryColor.withOpacity(0.01)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderColor: primaryColor,
                  borderWidth: 3,
                  markerSettings: MarkerSettings(isVisible: true, color: primaryColor, borderColor: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: ["day", "week", "month", "year"].map((period) {
          bool active = chartPeriod == period;
          return GestureDetector(
            onTap: () => setState(() => chartPeriod = period),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: active ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                boxShadow: active ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)] : null,
              ),
              child: Text(
                period.toUpperCase(),
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: active ? primaryColor : Colors.grey),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildExtraSummaryWidget() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage('https://www.transparenttextures.com/patterns/cubes.png'),
          opacity: 0.1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Quick Insights", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildInsightRow(Icons.trending_up, "Growth", "+12.5%", Colors.greenAccent),
          const Divider(color: Colors.white24),
          _buildInsightRow(Icons.timer, "Pending", "14 Orders", Colors.orangeAccent),
          const Divider(color: Colors.white24),
          _buildInsightRow(Icons.star, "Top Seller", "Product A", accentColor),
        ],
      ),
    );
  }

  Widget _buildInsightRow(IconData icon, String label, String val, Color iconCol) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: iconCol, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          const Spacer(),
          Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // دوال مساعدة للألوان والأيقونات
  IconData _getIconForIndex(int index) {
    List<IconData> icons = [Icons.account_balance_wallet, Icons.shopping_cart, Icons.people, Icons.bar_chart];
    return icons[index % icons.length];
  }

  Color _getColorForIndex(int index) {
    List<Color> colors = [primaryColor, Colors.orange, Colors.green, Colors.purple];
    return colors[index % colors.length];
  }
}