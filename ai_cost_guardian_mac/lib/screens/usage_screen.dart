import 'package:flutter/cupertino.dart';
import 'package:macos_ui/macos_ui.dart';

class UsageScreen extends StatelessWidget {
  const UsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MacosScaffold(
      toolBar: const ToolBar(
        title: Text('Usage Analytics'),
      ),
      children: [
        ContentArea(
          builder: (context, scrollController) {
            return const Center(
              child: Text('Usage Analytics Screen'),
            );
          },
        ),
      ],
    );
  }
}