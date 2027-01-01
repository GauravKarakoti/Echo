import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/automation_service.dart';

/// Thin endpoint that triggers the self-hosted n8n email workflow.
class AutomationEndpoint extends Endpoint {
  AutomationEndpoint({AutomationService? automation})
    : _automation = automation ?? AutomationService();

  final AutomationService _automation;

  @override
  bool get requireLogin => true;

  Future<WorkflowResult> triggerEmailWorkflow(
    Session session,
    UuidValue noteId,
  ) {
    return _automation.triggerEmailWorkflow(session, noteId);
  }
}
