import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:macos_ui/macos_ui.dart';
import 'package:intl/intl.dart';
import '../models/usage_record.dart';

class RecentActivity extends StatelessWidget {
  final List<UsageRecord> records;
  final dateFormat = DateFormat('MMM d, HH:mm');
  final currencyFormat = NumberFormat.currency(symbol: '\$');

  RecentActivity({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    final isDark = MacosTheme.of(context).brightness == Brightness.dark;

    if (records.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(
          child: Text('No recent activity'),
        ),
      );
    }

    return Column(
      children: records.map((record) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isDark ? Colors.white10 : Colors.black12,
              ),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _getProviderColor(record.providerName).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: MacosIcon(
                  _getProviderIcon(record.providerName),
                  color: _getProviderColor(record.providerName),
                  size: 16,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.model,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${record.totalTokens} tokens • ${dateFormat.format(record.timestamp)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                currencyFormat.format(record.cost),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  IconData _getProviderIcon(String provider) {
    if (provider.toLowerCase().contains('openai')) {
      return CupertinoIcons.sparkles;
    } else if (provider.toLowerCase().contains('anthropic')) {
      return CupertinoIcons.chat_bubble_2_fill;
    } else if (provider.toLowerCase().contains('google')) {
      return CupertinoIcons.globe;
    } else {
      return CupertinoIcons.square_stack_3d_up_fill;
    }
  }

  Color _getProviderColor(String provider) {
    if (provider.toLowerCase().contains('openai')) {
      return Colors.green;
    } else if (provider.toLowerCase().contains('anthropic')) {
      return Colors.orange;
    } else if (provider.toLowerCase().contains('google')) {
      return Colors.blue;
    } else {
      return Colors.purple;
    }
  }
}