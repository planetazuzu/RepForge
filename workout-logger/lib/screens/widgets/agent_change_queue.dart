import 'package:ai_orchestration_flutter/ai_orchestration_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/ai/orchestration/agent_change_review.dart';
import '../../theme/app_theme.dart';
import 'agent_change_details.dart';

String agentChangeTitle(String tool) => switch (tool) {
  'create_training_program' => 'Crear programa de entrenamiento',
  'update_training_program' => 'Actualizar programa de entrenamiento',
  'follow_training_program' => 'Seguir programa de entrenamiento',
  'create_routine' => 'Crear rutina',
  'update_routine' => 'Actualizar rutina',
  'add_custom_exercise' => 'Crear ejercicio',
  'update_exercise' => 'Actualizar ejercicio',
  _ => 'Aplicar cambio propuesto',
};

class AgentChangeQueue extends StatelessWidget {
  final AgentChangeReview review;
  final PendingAgentInput? pending;
  final Future<bool> Function(PendingAgentInput, Object?) onSubmit;
  const AgentChangeQueue({
    super.key,
    required this.review,
    required this.pending,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.sm,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          liveRegion: true,
          child: Text(
            'Review changes ${review.position}/${review.changes.length}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const Text(
          'Changes in this proposal. Review each before it is applied.',
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height:
              ((MediaQuery.sizeOf(context).height -
                          MediaQuery.viewInsetsOf(context).bottom) *
                      .35)
                  .clamp(80, 320),
          child: SingleChildScrollView(
            key: ValueKey(review.id),
            child: Column(
              children: [
                for (var i = 0; i < review.changes.length; i++)
                  _ChangeRow(
                    key: ValueKey(review.changes[i].call.id),
                    change: review.changes[i],
                    position: i + 1,
                    total: review.changes.length,
                    pending: pending,
                    onSubmit: onSubmit,
                  ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _ChangeRow extends StatelessWidget {
  final AgentChange change;
  final int position;
  final int total;
  final PendingAgentInput? pending;
  final Future<bool> Function(PendingAgentInput, Object?) onSubmit;
  const _ChangeRow({
    super.key,
    required this.change,
    required this.position,
    required this.total,
    required this.pending,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final target = pending;
    final details = AgentChangeDetails(
      tool: change.call.name,
      arguments: change.call.arguments,
    );
    final title = agentChangeTitle(change.call.name);
    final active =
        change.status == AgentChangeStatus.review &&
        target?.request.callId == change.call.id;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          Text(
            'Change $position/$total',
            style: Theme.of(context).textTheme.labelMedium,
          ),
          if (active)
            AgentApprovalPrompt(
              pending: target!,
              title: title,
              details: details,
              onSubmit: (value) => onSubmit(target, value),
            )
          else ...[
            Text(title, style: Theme.of(context).textTheme.titleSmall),
            details,
            Semantics(
              liveRegion: true,
              child: Text(switch (change.status) {
                AgentChangeStatus.waiting ||
                AgentChangeStatus.review => 'Pendiente de revisión',
                AgentChangeStatus.applying => 'Aplicando…',
                AgentChangeStatus.applied => 'Aplicado',
                AgentChangeStatus.declined => 'Rechazado',
                AgentChangeStatus.failed =>
                  'Requiere revisión: la acción no terminó con normalidad',
                AgentChangeStatus.interrupted =>
                  'Detenido: revisa los cambios que ya se hayan aplicado',
              }),
            ),
          ],
        ],
      ),
    );
  }
}
