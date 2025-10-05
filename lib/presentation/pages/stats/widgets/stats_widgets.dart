import 'package:flutter/material.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/core/utils/app_translator.dart';
import 'package:shimmer/shimmer.dart';
import 'package:listly/data/models/type_model.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class _AnimatedContent extends StatelessWidget {
    final Animation<double> animation;
    final Widget child;

    const _AnimatedContent({required this.animation, required this.child});

    @override
    Widget build(BuildContext context) {
        return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: SlideTransition(
                position: Tween<Offset>(
                    begin: const Offset(0, 0.3),
                    end: Offset.zero,
                ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
                child: child,
            ),
        );
    }
}


class StatsWidgets {
    static Widget buildLoadingState() {
        return ListView(
            padding: const EdgeInsets.all(16),
            children: [
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(3, (_) => _buildShimmerSummaryCard()),
                ),
                const SizedBox(height: 24),
                ...List.generate(3, (_) => Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: _buildShimmerCard(),
                )),
            ],
        );
    }

    static Widget _buildShimmerSummaryCard() {
        return Expanded(
            child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Column(
                            children: [
                                Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20))),
                                const SizedBox(height: 12),
                                Container(width: 30, height: 16, color: Colors.white),
                                const SizedBox(height: 8),
                                Container(width: 60, height: 12, color: Colors.white),
                            ],
                        ),
                    ),
                ),
            ),
        );
    }

    static Widget _buildShimmerCard() {
        return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
                padding: const EdgeInsets.all(20),
                child: Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            Container(width: 180, height: 20, color: Colors.white),
                            const SizedBox(height: 16),
                            Container(width: double.infinity, height: 200, color: Colors.white),
                        ],
                    ),
                ),
            ),
        );
    }

    static Widget buildContentState({
        required List filteredItems,
        required TypeProvider typeProvider,
        required Animation<double> summaryAnimation,
        required Animation<double> chart1Animation,
        required Animation<double> chart2Animation,
        required Animation<double> recentItemsAnimation,
        required BuildContext context,
    }) {
        final l10n = AppLocalizations.of(context)!;
        if (filteredItems.isEmpty) {
            return _buildEmptyStatsState(l10n, context);
        }

        final planCount = filteredItems.where((i) => ["Watching","Reading"].contains(i.statusUser)).length;
        final completedCount = filteredItems.where((i) => i.statusUser == "Completed").length;
        final droppedCount = filteredItems.where((i) => ["Dropped"].contains(i.statusUser)).length;

        final typeCount = <String, int>{};
        for (var i in filteredItems) {
            final typeName = typeProvider.types.firstWhere(
                (t) => t.id == i.typeId,
                orElse: () => TypeModel(id: 0, name: "Unknown"),
            ).name;
            typeCount[typeName] = (typeCount[typeName] ?? 0) + 1;
        }
        final typeData = typeCount.entries.map((e) => ChartData(e.key, e.value)).toList();

        final latestItems = (List.from(filteredItems)
            ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt)))
            .take(5)
            .toList();

        final statusData = [
            ChartData(l10n.statusUserPlan, planCount),
            ChartData(l10n.statusUserCompleted, completedCount),
            ChartData(l10n.statusUserDropped, droppedCount),
        ];

        return ListView(
            padding: const EdgeInsets.all(16),
            children: [
                Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Expanded(
                            child: _AnimatedContent(
                                animation: summaryAnimation,
                                child: summaryCard(l10n.statsSummaryTotal, filteredItems.length.toString(), Icons.list_alt, Colors.blue),
                            ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                            child: _AnimatedContent(
                                animation: summaryAnimation,
                                child: summaryCard(l10n.statusUserCompleted, completedCount.toString(), Icons.check_circle, Colors.green),
                            ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                            child: _AnimatedContent(
                                animation: summaryAnimation,
                                child: summaryCard(l10n.statusUserDropped, droppedCount.toString(), Icons.cancel, Colors.red),
                            ),
                        ),
                    ],
                ),
                const SizedBox(height: 24),
                _AnimatedContent(
                    animation: chart1Animation,
                    child: buildChartCard(
                        title: l10n.statsChartDistributionByType,
                        child: SizedBox(
                            height: 240,
                            child: SfCircularChart(
                                legend: Legend(isVisible: true, overflowMode: LegendItemOverflowMode.wrap, position: LegendPosition.bottom),
                                series: <PieSeries<ChartData, String>>[
                                    PieSeries<ChartData, String>(
                                        dataSource: typeData,
                                        xValueMapper: (ChartData data, _) => data.label,
                                        yValueMapper: (ChartData data, _) => data.value,
                                        dataLabelMapper: (ChartData data, _) => '${data.value}',
                                        dataLabelSettings: const DataLabelSettings(isVisible: true, labelPosition: ChartDataLabelPosition.outside),
                                    ),
                                ],
                            ),
                        ),
                    ),
                ),
                const SizedBox(height: 24),
                _AnimatedContent(
                    animation: chart2Animation,
                    child: buildChartCard(
                        title: l10n.statsChartDistributionByStatus,
                        child: SizedBox(
                            height: 240,
                            child: SfCartesianChart(
                                primaryXAxis: CategoryAxis(labelRotation: -45),
                                primaryYAxis: NumericAxis(minimum: 0, maximum: filteredItems.length.toDouble() + 1),
                                series: <ColumnSeries<ChartData, String>>[
                                    ColumnSeries<ChartData, String>(
                                        dataSource: statusData,
                                        xValueMapper: (ChartData data, _) => data.label,
                                        yValueMapper: (ChartData data, _) => data.value,
                                        dataLabelSettings: const DataLabelSettings(isVisible: true),
                                    ),
                                ],
                            ),
                        ),
                    ),
                ),
                const SizedBox(height: 24),
                _AnimatedContent(
                    animation: recentItemsAnimation,
                    child: buildChartCard(
                        title: l10n.statsChartRecentItems,
                        child: Column(
                            children: latestItems.map((i) {
                                final typeName = typeProvider.types.firstWhere(
                                    (t) => t.id == i.typeId,
                                    orElse: () => TypeModel(id: 0, name: "Unknown"),
                                ).name;
                                final translatedStatus = AppTranslator.translate(context,i.statusUser);
                                Color statusColor;
                                switch (i.statusUser) {
                                    case "Watching":
                                    case "Reading":
                                    case "Plan to Watch":
                                    case "Plan to Read":
                                        statusColor = Colors.orange;
                                        break;
                                    case "Completed":
                                        statusColor = Colors.green;
                                        break;
                                    case "Dropped":
                                    case "Not Started":
                                    default:
                                        statusColor = Colors.grey;
                                }
                                return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                        color: Colors.grey[50],
                                        borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: ListTile(
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                        leading: Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                                color: Theme.of(context).colorScheme.primary.withAlpha(25),
                                                shape: BoxShape.circle,
                                            ),
                                            child: Icon(Icons.bookmark, color: Theme.of(context).colorScheme.primary, size: 20),
                                        ),
                                        title: Text(i.title,
                                            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                                            overflow: TextOverflow.ellipsis),
                                        subtitle: Text(l10n.statsItemCardTypePrefix(typeName), style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                        trailing: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                            decoration: BoxDecoration(
                                                color: statusColor.withAlpha(25),
                                                borderRadius: BorderRadius.circular(16),
                                                border: Border.all(color: statusColor.withAlpha(76)),
                                            ),
                                            child: Text(
                                                translatedStatus,
                                                style: TextStyle(color: statusColor, fontSize: 12, fontWeight: FontWeight.w500),
                                            ),
                                        ),
                                    ),
                                );
                            }).toList(),
                        ),
                    ),
                ),
            ],
        );
    }

    static Widget _buildEmptyStatsState(AppLocalizations l10n, BuildContext context) {
        return Center(
            child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        _AnimatedStatsIcon(),
                        const SizedBox(height: 16),
                        Text(
                            l10n.statsNoData,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: AppColors.grey700,
                            ),
                            textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                            l10n.addItemHint,
                            style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                            ),
                            textAlign: TextAlign.center,
                        ),
                    ],
                ),
            ),
        );
    }

    static Widget summaryCard(String title, String value, IconData icon, Color color) {
        return Card(
            color: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    children: [
                        Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(color: color.withAlpha(25), shape: BoxShape.circle),
                            child: Icon(icon, color: color, size: 24),
                        ),
                        const SizedBox(height: 12),
                        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
                        const SizedBox(height: 4),
                        Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600]), textAlign: TextAlign.center),
                    ],
                ),
            ),
        );
    }

    static Widget buildChartCard({required String title, required Widget child}) {
        return Card(
            elevation: 3,
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 16),
                    child,
                ]),
            ),
        );
    }
}

class _AnimatedStatsIcon extends StatefulWidget {
    @override
    State<_AnimatedStatsIcon> createState() => _AnimatedStatsIconState();
}

class _AnimatedStatsIconState extends State<_AnimatedStatsIcon>
    with SingleTickerProviderStateMixin {
    late AnimationController _controller;
    late Animation<double> _scaleAnimation;

    @override
    void initState() {
        super.initState();
        _controller = AnimationController(
            duration: const Duration(milliseconds: 1500),
            vsync: this,
        )..repeat(reverse: true);
        _scaleAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
            CurvedAnimation(parent: _controller, curve: Curves.easeInOut)
        );
    }

    @override
    void dispose() {
        _controller.dispose();
        super.dispose();
    }

    @override
    Widget build(BuildContext context) {
        return Center(
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        ScaleTransition(
                            scale: _scaleAnimation,
                            child: Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                    color: AppColors.grey100.withAlpha(178),
                                    shape: BoxShape.circle,
                                ),
                                child: Icon(
                                    Icons.bar_chart,
                                    size: 56,
                                    color: AppColors.blue,
                                ),
                            ),
                        ),
                    ],
                ),
            ),
        );
    }
}

class ChartData {
    final String label;
    final int value;
    ChartData(this.label, this.value);
}