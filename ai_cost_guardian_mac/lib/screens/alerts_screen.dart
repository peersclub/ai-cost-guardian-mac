import 'package:flutter/cupertino.dart';
import 'package:macos_ui/macos_ui.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MacosScaffold(
      toolBar: const ToolBar(
        title: Text('Alerts'),
      ),
      children: [
        ContentArea(
          builder: (context, scrollController) {
            return const Center(
              child: Text('Alerts & Notifications Screen'),
            );
          },
        ),
      ],
    );
  }
}