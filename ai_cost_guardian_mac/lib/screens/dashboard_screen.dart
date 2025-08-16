import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:macos_ui/macos_ui.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../providers/app_state_provider.dart';
import '../widgets/stat_card.dart';
import '../widgets/cost_chart.dart';
import '../widgets/provider_breakdown.dart';
import '../widgets/recent_activity.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final currencyFormat = NumberFormat.currency(symbol: '\$');
  final numberFormat = NumberFormat.compact();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppStateProvider>().loadStatistics();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MacosScaffold(
      toolBar: ToolBar(
        title: const Text('Dashboard'),
        titleWidth: 150,
        actions: [
          ToolBarIconButton(
            label: 'Refresh',
            icon: const MacosIcon(CupertinoIcons.refresh),
            onPressed: _refreshData,
            showLabel: false,
          ),
          const ToolBarSpacer(),
          ToolBarPullDownButton(
            label: 'Time Range',
            icon: CupertinoIcons.calendar,
            items: [
              MacosPulldownMenuItem(
                label: 'Today',
                title: const Text('Today'),
                onTap: () => _changeTimeRange(0),
              ),
              MacosPulldownMenuItem(
                label: 'Last 7 Days',
                title: const Text('Last 7 Days'),
                onTap: () => _changeTimeRange(7),
              ),
              MacosPulldownMenuItem(
                label: 'Last 30 Days',
                title: const Text('Last 30 Days'),
                onTap: () => _changeTimeRange(30),
              ),
              MacosPulldownMenuItem(
                label: 'Last 90 Days',
                title: const Text('Last 90 Days'),
                onTap: () => _changeTimeRange(90),
              ),
            ],
          ),
        ],
      ),
      children: [
        ContentArea(
          builder: (context, scrollController) {
            return Consumer<AppStateProvider>(
              builder: (context, appState, child) {
                if (appState.isLoading) {
                  return const Center(
                    child: ProgressCircle(),
                  );
                }

                final stats = appState.statistics;
                final totalCost = stats['total_cost'] ?? 0.0;
                final totalTokens = stats['total_tokens'] ?? 0;
                final totalRequests = stats['total_requests'] ?? 0;
                final avgLatency = stats['average_latency'] ?? 0.0;
                final errorRate = stats['error_rate'] ?? 0.0;

                return SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Quick Stats
                      Row(
                        children: [
                          Expanded(
                            child: StatCard(
                              title: 'Total Cost',
                              value: currencyFormat.format(totalCost),
                              icon: CupertinoIcons.money_dollar_circle_fill,
                              color: Colors.green,
                              trend: _calculateTrend(totalCost),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: StatCard(
                              title: 'Total Tokens',
                              value: numberFormat.format(totalTokens),
                              icon: CupertinoIcons.textformat,
                              color: Colors.blue,
                              trend: _calculateTrend(totalTokens.toDouble()),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: StatCard(
                              title: 'API Requests',
                              value: numberFormat.format(totalRequests),
                              icon: CupertinoIcons.arrow_2_circlepath,
                              color: Colors.purple,
                              trend: _calculateTrend(totalRequests.toDouble()),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: StatCard(
                              title: 'Avg Latency',
                              value: '${avgLatency.toStringAsFixed(0)}ms',
                              icon: CupertinoIcons.speedometer,
                              color: Colors.orange,
                              trend: _calculateTrend(avgLatency, inverse: true),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Charts Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Cost Trend Chart
                          Expanded(
                            flex: 2,
                            child: MacosBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'Cost Trend',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          'Last 7 days',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: MacosTheme.of(context).brightness == Brightness.dark
                                                ? Colors.grey[400]
                                                : Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.all(16),
                                    child: SizedBox(
                                      height: 200,
                                      child: CostChart(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Provider Breakdown
                          Expanded(
                            child: MacosBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Text(
                                      'Provider Breakdown',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: SizedBox(
                                      height: 200,
                                      child: ProviderBreakdown(
                                        data: stats['by_provider'] ?? {},
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Recent Activity
                      MacosBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Recent Activity',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  MacosIconButton(
                                    icon: const MacosIcon(
                                      CupertinoIcons.arrow_right,
                                      size: 16,
                                    ),
                                    onPressed: () {
                                      // Navigate to usage screen
                                    },
                                  ),
                                ],
                              ),
                            ),
                            RecentActivity(
                              records: appState.recentUsage.take(10).toList(),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Alerts Summary
                      if (appState.unreadAlertCount > 0)
                        MacosBox(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const MacosIcon(
                                    CupertinoIcons.bell_fill,
                                    color: Colors.red,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${appState.unreadAlertCount} Unread Alerts',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        appState.unreadAlerts.first.message,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: MacosTheme.of(context).brightness == Brightness.dark
                                              ? Colors.grey[400]
                                              : Colors.grey[600],
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                PushButton(
                                  controlSize: ControlSize.small,
                                  onPressed: () {
                                    // Navigate to alerts screen
                                  },
                                  child: const Text('View All'),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  void _refreshData() {
    context.read<AppStateProvider>().loadStatistics();
  }

  void _changeTimeRange(int days) {
    final endDate = DateTime.now();
    final startDate = days == 0
        ? DateTime.now().subtract(const Duration(hours: 24))
        : DateTime.now().subtract(Duration(days: days));
    
    context.read<AppStateProvider>().loadStatistics(
      startDate: startDate,
      endDate: endDate,
    );
  }

  double _calculateTrend(double value, {bool inverse = false}) {
    // Mock trend calculation - in real app, compare with previous period
    final trend = (value * 0.1) * (inverse ? -1 : 1);
    return trend;
  }
}