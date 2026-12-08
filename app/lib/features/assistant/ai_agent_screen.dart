import 'package:connectrpc/connect.dart'
    show Code, ConnectException, TimeoutSignal;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/nav.dart';
import '../../core/api/engine.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/data.dart';
import '../../core/widgets/layout.dart';
import '../../gen/lab/v1/assistant.connect.client.dart';
import '../../gen/lab/v1/assistant.pb.dart';
import '../../l10n/app_localizations.dart';
import '../page_frame.dart';
import 'ai_model_picker.dart';

final aiAgentClientProvider = Provider(
  (ref) => AssistantServiceClient(ref.watch(transportProvider)),
);

final aiAgentSettingsProvider = FutureProvider<AiAgentSettings>(
  (ref) async =>
      (await ref
              .watch(aiAgentClientProvider)
              .getAiAgentSettings(
                GetAiAgentSettingsRequest(),
                signal: TimeoutSignal(const Duration(seconds: 5)),
              ))
          .settings,
  retry: apiRetry,
);

/// Keep the OpenAI disclosure tied to a confirmed legacy route.
bool legacyAssistantReady(AsyncValue<AiAgentSettings> state) =>
    state.value?.enabled == false ||
    switch (state.error) {
      ConnectException(code: Code.unimplemented) => true,
      _ => false,
    };

const _protocols = {
  AiProtocol.AI_PROTOCOL_CHAT_COMPLETIONS: 'Chat Completions',
  AiProtocol.AI_PROTOCOL_CLAUDE: 'Claude Messages',
  AiProtocol.AI_PROTOCOL_GEMINI: 'Gemini GenerateContent',
};

const _presets = {
  'OpenAI': 'https://api.openai.com/v1',
  'AvalAI': 'https://api.avalai.ir/v1',
  'OpenRouter': 'https://openrouter.ai/api/v1',
};

class AiAgentScreen extends ConsumerWidget {
  const AiAgentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L10n.of(context);
    return PageFrame(
      children: [
        PageHeader(
          title: Dest.aiAgent.label(l),
          subtitle: Dest.aiAgent.subtitle(l),
        ),
        ref
            .watch(aiAgentSettingsProvider)
            .when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WarningBanner(errorText(error)),
                  TextButton(
                    onPressed: () => ref.invalidate(aiAgentSettingsProvider),
                    child: Text(l.assistantOpportunityRetry),
                  ),
                ],
              ),
              data: (settings) => _Connections(settings: settings),
            ),
      ],
    );
  }
}

class _Connections extends ConsumerStatefulWidget {
  const _Connections({required this.settings});

  final AiAgentSettings settings;

  @override
  ConsumerState<_Connections> createState() => _ConnectionsState();
}

class _ConnectionsState extends ConsumerState<_Connections> {
  bool _busy = false;
  Object? _error;

  Future<void> _act(
    Future<void> Function(AssistantServiceClient) execute,
  ) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await execute(ref.read(aiAgentClientProvider));
      if (mounted) ref.invalidate(aiAgentSettingsProvider);
    } on Object catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _edit([AiConnection? connection]) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => _ConnectionForm(
        connection: connection,
        encryptionReady: widget.settings.encryptionReady,
      ),
    );
    if (saved == true && mounted) ref.invalidate(aiAgentSettingsProvider);
  }

  Future<void> _delete(AiConnection connection) async {
    final l = L10n.of(context);
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.aiAgentDeleteConnection),
        content: Text(l.aiAgentConfirmDeleteConnection),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.aiAgentDeleteConnection),
          ),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    await _act((client) async {
      await client.deleteAiConnection(
        DeleteAiConnectionRequest(connectionId: connection.id),
        signal: TimeoutSignal(const Duration(seconds: 10)),
      );
    });
  }

  Future<void> _setDefault(bool enabled, AiModelKey? model) =>
      _act((client) async {
        await client.setAiAgentDefault(
          SetAiAgentDefaultRequest(
            enabled: enabled,
            model: model == null ? null : aiModelRef(model),
          ),
          signal: TimeoutSignal(const Duration(seconds: 10)),
        );
      });

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final settings = widget.settings;
    final choices = aiModelChoices(settings);
    final key = aiModelKey(settings.defaultSelection);
    final current = choices.any((choice) => choice.$1 == key) ? key : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.md,
      children: [
        if (!settings.encryptionReady)
          WarningBanner(l.aiAgentEncryptionMissing),
        SectionCard(
          title: l.aiAgentDefaultModel,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButton<AiModelKey>(
                value: current,
                isExpanded: true,
                hint: Text(l.aiAgentDefaultModel),
                onChanged: _busy || !settings.encryptionReady
                    ? null
                    : (value) => _setDefault(settings.enabled, value),
                items: [
                  for (final choice in choices)
                    DropdownMenuItem(
                      value: choice.$1,
                      child: Text(
                        aiModelLabel(choice),
                        textDirection: TextDirection.ltr,
                      ),
                    ),
                ],
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: settings.enabled,
                title: Text(l.aiAgentEnable),
                onChanged:
                    !_busy &&
                        (settings.enabled ||
                            (current != null && settings.encryptionReady))
                    ? (enabled) => _setDefault(enabled, current)
                    : null,
              ),
            ],
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilledButton(
            onPressed: !_busy && settings.encryptionReady
                ? () => _edit()
                : null,
            child: Text(l.aiAgentAddConnection),
          ),
        ),
        if (settings.connections.isEmpty) Text(l.aiAgentConnectionsEmpty),
        for (final connection in settings.connections)
          SectionCard(
            title: connection.name,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpace.sm,
              children: [
                Text(connection.baseUrl, textDirection: TextDirection.ltr),
                Text(
                  [
                    _protocols[connection.protocol],
                    connection.enabled
                        ? l.aiAgentConnectionEnabled
                        : l.aiAgentConnectionDisabled,
                    connection.keyConfigured
                        ? l.aiAgentKeyReady
                        : l.aiAgentKeyMissing,
                  ].join(' · '),
                ),
                if (!connection.catalogAvailable)
                  Text(l.aiAgentCatalogUnverified, style: AppText.caption),
                Wrap(
                  spacing: AppSpace.sm,
                  children: [
                    OutlinedButton(
                      onPressed: _busy ? null : () => _edit(connection),
                      child: Text(l.aiAgentEditConnection),
                    ),
                    TextButton(
                      onPressed: _busy ? null : () => _delete(connection),
                      child: Text(l.aiAgentDeleteConnection),
                    ),
                  ],
                ),
              ],
            ),
          ),
        if (_busy) const LinearProgressIndicator(),
        if (_error case final error?) WarningBanner(errorText(error)),
      ],
    );
  }
}

class _ConnectionForm extends ConsumerStatefulWidget {
  const _ConnectionForm({
    required this.connection,
    required this.encryptionReady,
  });

  final AiConnection? connection;
  final bool encryptionReady;

  @override
  ConsumerState<_ConnectionForm> createState() => _ConnectionFormState();
}

class _ConnectionFormState extends ConsumerState<_ConnectionForm> {
  late final _name = TextEditingController(text: widget.connection?.name);
  late final _base = TextEditingController(text: widget.connection?.baseUrl);
  late final _daily = TextEditingController(
    text: (widget.connection?.dailyRequests ?? 0).toString(),
  );
  final _key = TextEditingController();
  final _model = TextEditingController();
  late final _models = {
    for (final m in widget.connection?.models ?? <AiConnectionModel>[]) m.id: m,
  };
  late var _protocol =
      widget.connection?.protocol ?? AiProtocol.AI_PROTOCOL_CHAT_COMPLETIONS;
  late var _enabled = widget.connection?.enabled ?? false;
  List<String> _catalog = [];
  var _keyRevision = 0;
  bool _busy = false;
  String? _notice;
  Object? _error;

  bool get _editing => widget.connection != null;
  bool get _compatible => _protocol == AiProtocol.AI_PROTOCOL_CHAT_COMPLETIONS;

  @override
  void dispose() {
    for (final controller in [_name, _base, _daily, _key, _model]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _act(
    Future<void> Function(AssistantServiceClient) execute,
  ) async {
    setState(() {
      _busy = true;
      _notice = null;
      _error = null;
    });
    try {
      await execute(ref.read(aiAgentClientProvider));
    } on Object catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() => _act((client) async {
    final key = _key.text.trim();
    // Remount the masked field so web semantics discard the submitted value.
    _key.clear();
    setState(() => _keyRevision++);
    await client.saveAiConnection(
      SaveAiConnectionRequest(
        connection: AiConnection(
          id: widget.connection?.id,
          name: _name.text.trim(),
          protocol: _protocol,
          baseUrl: _base.text.trim(),
          enabled: _enabled,
          dailyRequests: int.parse(_daily.text.trim()),
          models: _models.values,
        ),
        apiKey: key,
      ),
      signal: TimeoutSignal(const Duration(seconds: 15)),
    );
    if (mounted) Navigator.pop(context, true);
  });

  Future<void> _list() => _act((client) async {
    final reply = await client.listAiConnectionModels(
      ListAiConnectionModelsRequest(connectionId: widget.connection!.id),
      signal: TimeoutSignal(const Duration(seconds: 15)),
    );
    if (!mounted) return;
    setState(() {
      _catalog = reply.modelIds;
      final l = L10n.of(context);
      _notice = !reply.catalogAvailable
          ? l.aiAgentCatalogUnverified
          : _catalog.isEmpty
          ? l.aiAgentNoModels
          : l.aiAgentConnected;
    });
  });

  void _add(String id) {
    if (id.isEmpty || _models.containsKey(id)) return;
    setState(() {
      _models[id] = AiConnectionModel(id: id);
      _model.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final daily = int.tryParse(_daily.text.trim());
    final canSave =
        !_busy &&
        _name.text.trim().isNotEmpty &&
        (!_compatible || _base.text.trim().isNotEmpty) &&
        (_editing || _key.text.trim().isNotEmpty) &&
        daily != null &&
        daily >= 0 &&
        daily <= 2147483647;
    return AlertDialog(
      title: Text(_editing ? l.aiAgentEditConnection : l.aiAgentAddConnection),
      scrollable: true,
      content: SizedBox(
        width: 580,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpace.sm,
          children: [
            if (!_editing)
              DropdownButton<AiProtocol>(
                value: _protocol,
                isExpanded: true,
                onChanged: _busy
                    ? null
                    : (value) => setState(() {
                        if (value != null) _protocol = value;
                        _models.clear();
                      }),
                items: [
                  for (final item in _protocols.entries)
                    DropdownMenuItem(value: item.key, child: Text(item.value)),
                ],
              ),
            if (!_editing && _compatible)
              DropdownButton<String>(
                hint: Text(l.aiAgentPreset),
                isExpanded: true,
                onChanged: _busy
                    ? null
                    : (value) => setState(() {
                        _base.text = _presets[value] ?? '';
                        if (_name.text.trim().isEmpty &&
                            _presets.containsKey(value)) {
                          _name.text = value!;
                        }
                      }),
                items: [
                  for (final preset in _presets.keys)
                    DropdownMenuItem(value: preset, child: Text(preset)),
                  DropdownMenuItem(value: '', child: Text(l.aiAgentCustom)),
                ],
              ),
            TextField(
              controller: _name,
              enabled: !_busy,
              decoration: InputDecoration(labelText: l.aiAgentConnectionName),
              onChanged: (_) => setState(() {}),
            ),
            if (_compatible || _editing)
              TextField(
                controller: _base,
                enabled: !_busy && !_editing,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(labelText: l.aiAgentBaseUrl),
                onChanged: (_) => setState(() {}),
              ),
            TextField(
              key: ValueKey(_keyRevision),
              controller: _key,
              enabled: !_busy && widget.encryptionReady,
              obscureText: true,
              autocorrect: false,
              enableSuggestions: false,
              textDirection: TextDirection.ltr,
              maxLength: 512,
              decoration: InputDecoration(
                labelText: l.aiAgentKey,
                counterText: '',
              ),
              onChanged: (_) => setState(() {}),
            ),
            if (_editing) ...[
              OutlinedButton(
                onPressed: !_busy && widget.encryptionReady ? _list : null,
                child: Text(l.aiAgentTestConnection),
              ),
              if (_catalog.isNotEmpty)
                DropdownButton<String>(
                  isExpanded: true,
                  hint: Text(l.aiAgentAllowedModels),
                  onChanged: _busy ? null : (id) => _add(id ?? ''),
                  items: [
                    for (final id in _catalog.where(
                      (id) => !_models.containsKey(id),
                    ))
                      DropdownMenuItem(
                        value: id,
                        child: Text(id, overflow: TextOverflow.ellipsis),
                      ),
                  ],
                ),
              TextField(
                controller: _model,
                enabled: !_busy,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(labelText: l.aiAgentManualModel),
                onSubmitted: (id) => _add(id.trim()),
              ),
              OutlinedButton(
                onPressed: _busy ? null : () => _add(_model.text.trim()),
                child: Text(l.aiAgentAddModel),
              ),
              for (final model in _models.values)
                _ModelSettings(
                  model: model,
                  compatible: _compatible,
                  disabled: _busy,
                  onChanged: (value) =>
                      setState(() => _models[model.id] = value),
                  onRemove: () => setState(() {
                    _models.remove(model.id);
                    if (_models.isEmpty) _enabled = false;
                  }),
                ),
              TextField(
                controller: _daily,
                enabled: !_busy,
                keyboardType: TextInputType.number,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(labelText: l.aiAgentDaily),
              ),
              Text(l.aiAgentDailyHelp, style: AppText.caption),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.aiAgentEnableConnection),
                value: _enabled,
                onChanged: !_busy && _models.isNotEmpty
                    ? (value) => setState(() => _enabled = value)
                    : null,
              ),
            ],
            if (_busy) const LinearProgressIndicator(),
            if (_notice case final notice?)
              Semantics(liveRegion: true, child: Text(notice)),
            if (_error case final error?) WarningBanner(errorText(error)),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(onPressed: canSave ? _save : null, child: Text(l.save)),
      ],
    );
  }
}

class _ModelSettings extends StatelessWidget {
  const _ModelSettings({
    required this.model,
    required this.compatible,
    required this.disabled,
    required this.onChanged,
    required this.onRemove,
  });

  final AiConnectionModel model;
  final bool compatible, disabled;
  final ValueChanged<AiConnectionModel> onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(model.id, textDirection: TextDirection.ltr),
      trailing: IconButton(
        tooltip: l.aiAgentRemoveModel,
        icon: const Icon(Icons.close),
        onPressed: disabled ? null : onRemove,
      ),
      subtitle: compatible
          ? Wrap(
              spacing: AppSpace.sm,
              children: [
                FilterChip(
                  label: Text(l.aiAgentJsonMode),
                  selected: model.jsonMode,
                  onSelected: disabled
                      ? null
                      : (value) => onChanged(
                          AiConnectionModel(
                            id: model.id,
                            jsonMode: value,
                            legacyTokenLimit: model.legacyTokenLimit,
                          ),
                        ),
                ),
                FilterChip(
                  label: Text(l.aiAgentLegacyTokenLimit),
                  selected: model.legacyTokenLimit,
                  onSelected: disabled
                      ? null
                      : (value) => onChanged(
                          AiConnectionModel(
                            id: model.id,
                            jsonMode: model.jsonMode,
                            legacyTokenLimit: value,
                          ),
                        ),
                ),
              ],
            )
          : null,
    );
  }
}
