import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:macos_ui/macos_ui.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import '../models/ai_provider.dart';

class ProvidersScreen extends StatelessWidget {
  const ProvidersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MacosScaffold(
      toolBar: ToolBar(
        title: const Text('AI Providers'),
        actions: [
          ToolBarIconButton(
            label: 'Add Provider',
            icon: const MacosIcon(CupertinoIcons.add),
            onPressed: () => _showAddProviderDialog(context),
            showLabel: true,
          ),
        ],
      ),
      children: [
        ContentArea(
          builder: (context, scrollController) {
            return Consumer<AppStateProvider>(
              builder: (context, appState, child) {
                if (appState.isLoading) {
                  return const Center(child: ProgressCircle());
                }

                if (appState.providers.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const MacosIcon(
                          CupertinoIcons.square_stack_3d_up,
                          size: 64,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'No providers configured',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Add your first AI provider to start tracking usage',
                          style: TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 24),
                        PushButton(
                          controlSize: ControlSize.large,
                          onPressed: () => _showAddProviderDialog(context),
                          child: const Text('Add Provider'),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  itemCount: appState.providers.length,
                  itemBuilder: (context, index) {
                    final provider = appState.providers[index];
                    return _ProviderCard(provider: provider);
                  },
                );
              },
            );
          },
        ),
      ],
    );
  }

  void _showAddProviderDialog(BuildContext context) {
    // Show add provider dialog
    showMacosSheet(
      context: context,
      builder: (_) => const _AddProviderDialog(),
    );
  }
}

class _ProviderCard extends StatelessWidget {
  final AIProvider provider;

  const _ProviderCard({required this.provider});

  @override
  Widget build(BuildContext context) {
    return MacosBox(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            _getProviderIcon(provider.type),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider.name,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    provider.type.toString().split('.').last.toUpperCase(),
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            MacosSwitch(
              value: provider.isActive,
              onChanged: (value) {
                // Toggle provider active state
              },
            ),
            const SizedBox(width: 16),
            MacosIconButton(
              icon: const MacosIcon(CupertinoIcons.gear),
              onPressed: () {
                // Show edit dialog
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _getProviderIcon(AIProviderType type) {
    IconData icon;
    Color color;

    switch (type) {
      case AIProviderType.openai:
        icon = CupertinoIcons.sparkles;
        color = Colors.green;
        break;
      case AIProviderType.anthropic:
        icon = CupertinoIcons.chat_bubble_2_fill;
        color = Colors.orange;
        break;
      case AIProviderType.google:
        icon = CupertinoIcons.globe;
        color = Colors.blue;
        break;
      case AIProviderType.grok:
        icon = CupertinoIcons.bolt_fill;
        color = Colors.purple;
        break;
      default:
        icon = CupertinoIcons.square_stack_3d_up_fill;
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: MacosIcon(icon, color: color, size: 24),
    );
  }
}

class _AddProviderDialog extends StatefulWidget {
  const _AddProviderDialog();

  @override
  State<_AddProviderDialog> createState() => _AddProviderDialogState();
}

class _AddProviderDialogState extends State<_AddProviderDialog> {
  final _nameController = TextEditingController();
  final _apiKeyController = TextEditingController();
  final _baseUrlController = TextEditingController();
  AIProviderType _selectedType = AIProviderType.openai;

  @override
  Widget build(BuildContext context) {
    return MacosSheet(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add AI Provider',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            MacosTextField(
              controller: _nameController,
              placeholder: 'Provider Name',
            ),
            const SizedBox(height: 16),
            MacosPopupButton<AIProviderType>(
              value: _selectedType,
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedType = value);
                }
              },
              items: AIProviderType.values
                  .map((type) => MacosPopupMenuItem(
                        value: type,
                        child: Text(type.toString().split('.').last),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 16),
            MacosTextField(
              controller: _apiKeyController,
              placeholder: 'API Key',
              obscureText: true,
            ),
            const SizedBox(height: 16),
            MacosTextField(
              controller: _baseUrlController,
              placeholder: 'Base URL (optional)',
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                PushButton(
                  secondary: true,
                  controlSize: ControlSize.large,
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                PushButton(
                  controlSize: ControlSize.large,
                  onPressed: _saveProvider,
                  child: const Text('Add Provider'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _saveProvider() {
    // Implement save logic
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _apiKeyController.dispose();
    _baseUrlController.dispose();
    super.dispose();
  }
}