import 'package:flutter/cupertino.dart';
import 'package:macos_ui/macos_ui.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MacosScaffold(
      toolBar: const ToolBar(
        title: Text('Projects'),
      ),
      children: [
        ContentArea(
          builder: (context, scrollController) {
            return const Center(
              child: Text('Projects Management Screen'),
            );
          },
        ),
      ],
    );
  }
}