import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:path_provider/path_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final lmUrl = TextEditingController();
  final lmModel = TextEditingController();
  final comfyUrl = TextEditingController();
  final workflowName = TextEditingController();
  final titleNode = TextEditingController();
  final titleKey = TextEditingController();
  final lyricsNode = TextEditingController();
  final lyricsKey = TextEditingController();
  final tagsNode = TextEditingController();
  final tagsKey = TextEditingController();
  final promptNode = TextEditingController();
  final promptKey = TextEditingController();
  final durationNode = TextEditingController();
  final durationKey = TextEditingController();
  final secondaryDurationNode = TextEditingController();
  final secondaryDurationKey = TextEditingController();
  final outputNode = TextEditingController();
  final defaultLanguage = TextEditingController();
  final defaultGenre = TextEditingController();
  final defaultDuration = TextEditingController();
  bool initialized = false;
  String workflowJson = '';
  AppThemeMode themeMode = AppThemeMode.dark;
  bool voice = true;
  bool autoSave = true;
  bool autoplay = true;
  ApiConnectionStatus lmStatus = const ApiConnectionStatus();
  ApiConnectionStatus comfyStatus = const ApiConnectionStatus();
  String? notice;

  void initialize(AppSettings value) {
    if (initialized) {
      return;
    }
    initialized = true;
    lmUrl.text = value.lmStudioUrl;
    lmModel.text = value.lmStudioModel;
    comfyUrl.text = value.comfyUiUrl;
    workflowName.text = value.workflowName;
    workflowJson = value.workflowJson;
    titleNode.text = value.titleNodeId;
    titleKey.text = value.titleInputKey;
    lyricsNode.text = value.lyricsNodeId;
    lyricsKey.text = value.lyricsInputKey;
    tagsNode.text = value.tagsNodeId;
    tagsKey.text = value.tagsInputKey;
    promptNode.text = value.promptNodeId;
    promptKey.text = value.promptInputKey;
    durationNode.text = value.durationNodeId;
    durationKey.text = value.durationInputKey;
    secondaryDurationNode.text = value.secondaryDurationNodeId;
    secondaryDurationKey.text = value.secondaryDurationInputKey;
    outputNode.text = value.outputNodeId;
    defaultLanguage.text = value.defaultLanguage;
    defaultGenre.text = value.defaultGenre;
    defaultDuration.text = '${value.defaultDuration}';
    themeMode = value.themeMode;
    voice = value.enableVoiceInput;
    autoSave = value.autoSaveGenerations;
    autoplay = value.autoplayEnabled;
  }

  AppSettings get value => AppSettings(
    lmStudioUrl: lmUrl.text.trim(),
    lmStudioModel: lmModel.text.trim(),
    comfyUiUrl: comfyUrl.text.trim(),
    workflowName: workflowName.text.trim(),
    workflowJson: workflowJson,
    titleNodeId: titleNode.text.trim(),
    titleInputKey: titleKey.text.trim(),
    lyricsNodeId: lyricsNode.text.trim(),
    lyricsInputKey: lyricsKey.text.trim(),
    tagsNodeId: tagsNode.text.trim(),
    tagsInputKey: tagsKey.text.trim(),
    promptNodeId: promptNode.text.trim(),
    promptInputKey: promptKey.text.trim(),
    durationNodeId: durationNode.text.trim(),
    durationInputKey: durationKey.text.trim(),
    secondaryDurationNodeId: secondaryDurationNode.text.trim(),
    secondaryDurationInputKey: secondaryDurationKey.text.trim(),
    outputNodeId: outputNode.text.trim(),
    themeMode: themeMode,
    defaultLanguage: defaultLanguage.text.trim(),
    defaultGenre: defaultGenre.text.trim(),
    defaultDuration: int.tryParse(defaultDuration.text) ?? 180,
    enableVoiceInput: voice,
    autoSaveGenerations: autoSave,
    autoplayEnabled: autoplay,
  );

  Future<void> save() async {
    await ref.read(settingsControllerProvider.notifier).saveSettings(value);
    if (mounted) setState(() => notice = 'Settings saved on this device');
  }

  Future<void> importWorkflow() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    final path = result?.files.single.path;
    if (path == null) return;
    try {
      final content = await File(path).readAsString();
      final decoded = jsonDecode(content);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException();
      }
      setState(() {
        workflowJson = content;
        workflowName.text = result!.files.single.name.replaceFirst(
          RegExp(r'\.json$', caseSensitive: false),
          '',
        );
        _detectBindings(decoded);
        notice = 'Workflow imported and known Ace-Step bindings detected.';
      });
    } catch (_) {
      setState(
        () => notice = 'That file is not a valid ComfyUI API workflow JSON.',
      );
    }
  }

  void _detectBindings(Map<String, dynamic> graph) {
    for (final entry in graph.entries) {
      final node = entry.value;
      if (node is! Map<String, dynamic>) continue;
      switch (node['class_type']) {
        case 'TextEncodeAceStepAudio1.5':
          lyricsNode.text = entry.key;
          lyricsKey.text = 'lyrics';
          tagsNode.text = entry.key;
          tagsKey.text = 'tags';
          durationNode.text = entry.key;
          durationKey.text = 'duration';
        case 'EmptyAceStep1.5LatentAudio':
          secondaryDurationNode.text = entry.key;
          secondaryDurationKey.text = 'seconds';
        case 'SaveAudioMP3':
          titleNode.text = entry.key;
          titleKey.text = 'filename_prefix';
          outputNode.text = entry.key;
      }
    }
  }

  @override
  void dispose() {
    for (final controller in [
      lmUrl,
      lmModel,
      comfyUrl,
      workflowName,
      titleNode,
      titleKey,
      lyricsNode,
      lyricsKey,
      tagsNode,
      tagsKey,
      promptNode,
      promptKey,
      durationNode,
      durationKey,
      secondaryDurationNode,
      secondaryDurationKey,
      outputNode,
      defaultLanguage,
      defaultGenre,
      defaultDuration,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsControllerProvider);
    return settings.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => EmptyState(
        icon: Icons.error_outline,
        title: 'Settings unavailable',
        message: error.toString(),
      ),
      data: (current) {
        initialize(current);
        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 120),
            children: [
              Text(
                'SETTINGS',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  letterSpacing: 2,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Connect your studio.',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 24),
              _SettingsCard(
                title: 'LM Studio',
                icon: Icons.psychology_alt_outlined,
                children: [
                  TextField(
                    controller: lmUrl,
                    keyboardType: TextInputType.url,
                    autocorrect: false,
                    decoration: const InputDecoration(
                      labelText: 'API URL',
                      hintText: 'http://your-computer:1234',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: lmModel,
                    autocorrect: false,
                    decoration: const InputDecoration(labelText: 'Model name'),
                  ),
                  const SizedBox(height: 12),
                  _ConnectionButton(
                    status: lmStatus,
                    label: 'Test LM Studio',
                    onPressed: () async {
                      setState(
                        () => lmStatus = const ApiConnectionStatus(
                          kind: ApiConnectionKind.testing,
                        ),
                      );
                      final status = await ref
                          .read(lmStudioServiceProvider)
                          .testConnection(value);
                      if (mounted) setState(() => lmStatus = status);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _SettingsCard(
                title: 'ComfyUI / Ace-Step',
                icon: Icons.graphic_eq,
                children: [
                  TextField(
                    controller: comfyUrl,
                    keyboardType: TextInputType.url,
                    autocorrect: false,
                    decoration: const InputDecoration(
                      labelText: 'ComfyUI URL',
                      hintText: 'http://your-computer:8188',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: workflowName,
                    decoration: const InputDecoration(
                      labelText: 'Workflow name',
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: importWorkflow,
                    icon: const Icon(Icons.upload_file),
                    label: Text(
                      workflowJson.isEmpty
                          ? 'Import API workflow JSON'
                          : 'Replace workflow JSON',
                    ),
                  ),
                  if (workflowJson.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        'Workflow loaded • ${(utf8.encode(workflowJson).length / 1024).toStringAsFixed(1)} KB',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  const SizedBox(height: 14),
                  Text(
                    'WORKFLOW BINDINGS',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 8),
                  _BindingRow(
                    label: 'Title / filename',
                    node: titleNode,
                    input: titleKey,
                  ),
                  _BindingRow(
                    label: 'Lyrics',
                    node: lyricsNode,
                    input: lyricsKey,
                  ),
                  _BindingRow(label: 'Tags', node: tagsNode, input: tagsKey),
                  _BindingRow(
                    label: 'Music prompt',
                    node: promptNode,
                    input: promptKey,
                  ),
                  _BindingRow(
                    label: 'Duration',
                    node: durationNode,
                    input: durationKey,
                  ),
                  _BindingRow(
                    label: 'Duration (latent)',
                    node: secondaryDurationNode,
                    input: secondaryDurationKey,
                  ),
                  TextField(
                    controller: outputNode,
                    decoration: const InputDecoration(
                      labelText: 'Output node ID (optional)',
                    ),
                  ),
                  const SizedBox(height: 12),
                  _ConnectionButton(
                    status: comfyStatus,
                    label: 'Test ComfyUI',
                    onPressed: () async {
                      setState(
                        () => comfyStatus = const ApiConnectionStatus(
                          kind: ApiConnectionKind.testing,
                        ),
                      );
                      final status = await ref
                          .read(comfyUiServiceProvider)
                          .testConnection(comfyUrl.text);
                      if (mounted) setState(() => comfyStatus = status);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _SettingsCard(
                title: 'Preferences',
                icon: Icons.tune,
                children: [
                  DropdownButtonFormField<AppThemeMode>(
                    initialValue: themeMode,
                    decoration: const InputDecoration(labelText: 'Theme'),
                    items: AppThemeMode.values
                        .map(
                          (mode) => DropdownMenuItem(
                            value: mode,
                            child: Text(
                              mode.name[0].toUpperCase() +
                                  mode.name.substring(1),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (mode) =>
                        setState(() => themeMode = mode ?? AppThemeMode.dark),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: defaultLanguage,
                    decoration: const InputDecoration(
                      labelText: 'Default language',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: defaultGenre,
                    decoration: const InputDecoration(
                      labelText: 'Default genre',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: defaultDuration,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Default duration (seconds)',
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Enable voice input'),
                    value: voice,
                    onChanged: (value) => setState(() => voice = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Auto-save generations'),
                    subtitle: const Text(
                      'Keep completed tracks in the private offline library',
                    ),
                    value: autoSave,
                    onChanged: (value) => setState(() => autoSave = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Autoplay next track'),
                    subtitle: const Text(
                      'Continue through the active library or playlist queue',
                    ),
                    value: autoplay,
                    onChanged: (value) => setState(() => autoplay = value),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _SettingsCard(
                title: 'Storage',
                icon: Icons.storage_outlined,
                children: [
                  FutureBuilder<Directory>(
                    future: getApplicationDocumentsDirectory(),
                    builder: (context, snapshot) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Private output folder'),
                      subtitle: Text(snapshot.data?.path ?? 'Loading…'),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.cleaning_services_outlined),
                    title: const Text('Clear cache'),
                    subtitle: const Text(
                      'Removes temporary exports and incomplete downloads only.',
                    ),
                    onTap: () async {
                      await ref.read(fileStorageProvider).clearCache();
                      if (mounted) {
                        setState(() => notice = 'Temporary cache cleared');
                      }
                    },
                  ),
                  const Divider(),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.delete_sweep_outlined),
                    title: const Text('Clear generation history'),
                    subtitle: const Text(
                      'Deletes private library data and managed audio. Exported copies remain.',
                    ),
                    onTap: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Clear library?'),
                          content: const Text(
                            'This permanently deletes Musifyy’s saved tracks and private audio files. External exports are not affected.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Clear'),
                            ),
                          ],
                        ),
                      );
                      if (confirmed == true) {
                        await ref.read(songRepositoryProvider).clear();
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              GlassCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.wifi_tethering,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Your phone and AI workstation must be on the same Wi-Fi. Ensure LM Studio and ComfyUI listen on the LAN and your firewall allows the configured ports. Plain HTTP traffic is visible to the local network.',
                      ),
                    ),
                  ],
                ),
              ),
              if (notice != null) ...[
                const SizedBox(height: 12),
                Text(notice!, textAlign: TextAlign.center),
              ],
              const SizedBox(height: 24),
              GradientButton(
                label: 'Save settings',
                icon: Icons.save_rounded,
                onPressed: save,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.title,
    required this.icon,
    required this.children,
  });
  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => GlassCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 10),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        const SizedBox(height: 18),
        ...children,
      ],
    ),
  );
}

class _BindingRow extends StatelessWidget {
  const _BindingRow({
    required this.label,
    required this.node,
    required this.input,
  });
  final String label;
  final TextEditingController node;
  final TextEditingController input;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        Expanded(
          child: TextField(
            controller: node,
            decoration: InputDecoration(labelText: '$label node ID'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextField(
            controller: input,
            decoration: const InputDecoration(labelText: 'Input key'),
          ),
        ),
      ],
    ),
  );
}

class _ConnectionButton extends StatelessWidget {
  const _ConnectionButton({
    required this.status,
    required this.label,
    required this.onPressed,
  });
  final ApiConnectionStatus status;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      OutlinedButton.icon(
        onPressed: status.kind == ApiConnectionKind.testing ? null : onPressed,
        icon: status.kind == ApiConnectionKind.testing
            ? const SizedBox.square(
                dimension: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(
                status.kind == ApiConnectionKind.connected
                    ? Icons.check_circle
                    : Icons.wifi_find,
              ),
        label: Text(
          status.kind == ApiConnectionKind.connected && status.latencyMs != null
              ? '${status.message} • ${status.latencyMs} ms'
              : label,
        ),
      ),
      if (status.message != null && status.kind != ApiConnectionKind.connected)
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            status.message!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
    ],
  );
}
