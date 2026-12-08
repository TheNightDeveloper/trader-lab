import 'package:material_ui/material_ui.dart';

import '../../core/theme/tokens.dart';
import '../../gen/lab/v1/assistant.pb.dart';

typedef AiModelKey = (String connection, String model);
typedef AiModelChoice = (AiModelKey key, String connection, String destination);

AiModelRef aiModelRef(AiModelKey key) =>
    AiModelRef(connectionId: key.$1, modelId: key.$2);

AiModelKey aiModelKey(AiModelRef ref) => (ref.connectionId, ref.modelId);

List<AiModelChoice> aiModelChoices(AiAgentSettings settings) => [
  for (final connection in settings.connections)
    if (connection.enabled)
      for (final model in connection.models)
        ((connection.id, model.id), connection.name, connection.baseUrl),
];

String aiModelLabel(AiModelChoice choice) => '${choice.$2} · ${choice.$1.$2}';

/// The same connection-aware picker is used for analysis and strategy drafts.
class AiModelPicker extends StatelessWidget {
  const AiModelPicker({
    super.key,
    required this.choices,
    required this.selected,
    required this.limit,
    this.onChanged,
  });

  final List<AiModelChoice> choices;
  final Set<AiModelKey> selected;
  final int limit;
  final ValueChanged<Set<AiModelKey>>? onChanged;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpace.sm,
    runSpacing: AppSpace.xs,
    children: [
      for (final choice in choices)
        FilterChip(
          label: Text(aiModelLabel(choice), textDirection: TextDirection.ltr),
          selected: selected.contains(choice.$1),
          onSelected:
              onChanged != null &&
                  (limit == 1 ||
                      selected.length < limit ||
                      selected.contains(choice.$1))
              ? (value) => onChanged!(
                  limit == 1 && value
                      ? {choice.$1}
                      : {
                          ...selected.where((id) => id != choice.$1),
                          if (value) choice.$1,
                        },
                )
              : null,
        ),
    ],
  );
}
