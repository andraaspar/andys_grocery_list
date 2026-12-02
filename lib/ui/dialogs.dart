import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../model/todo_document.dart';

/// Asks before deleting [n] selected items (plan §6). Returns true to delete.
Future<bool> confirmDeleteItems(BuildContext context, int n) =>
    _confirm(context, context.l10n.confirmDeleteItems(n));

/// Asks before deleting [list] (plan §4). Returns true to delete.
Future<bool> confirmDeleteList(BuildContext context, TodoList list) async {
  final n = list.items.where((i) => i.text.isNotEmpty).length;
  final l10n = context.l10n;
  final name = list.name;
  final question = switch ((name.isEmpty, n == 0)) {
    (true, true) => l10n.confirmDeleteList,
    (true, false) => l10n.confirmDeleteListWithItems(n),
    (false, true) => l10n.confirmDeleteNamedList(name),
    (false, false) => l10n.confirmDeleteNamedListWithItems(name, n),
  };
  return _confirm(context, question);
}

Future<bool> _confirm(BuildContext context, String question) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) {
      final theme = Theme.of(context);
      final scheme = theme.colorScheme;
      final l10n = context.l10n;
      return AlertDialog(
        // Even room around the question, and buttons close to the edges.
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        content: Text(question, style: theme.textTheme.bodyLarge),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      );
    },
  );
  return ok ?? false;
}
