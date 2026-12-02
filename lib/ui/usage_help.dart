import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../model/todo_document.dart';
import 'item_row.dart';
import 'theme.dart';

/// Short instructions shown below the last list, behind a centred
/// "How to use" button that expands and collapses them.
class UsageHelp extends StatefulWidget {
  const UsageHelp({
    super.key,
    this.initiallyExpanded = true,
    this.onExpandedChanged,
    this.viewMode = false,
  });

  /// View mode gets fewer tips: only what can be done in it, and how to
  /// leave it.
  final bool viewMode;

  final bool initiallyExpanded;
  final ValueChanged<bool>? onExpandedChanged;

  @override
  State<UsageHelp> createState() => _UsageHelpState();
}

class _UsageHelpState extends State<UsageHelp> {
  late bool _expanded = widget.initiallyExpanded;

  void _toggle() {
    setState(() => _expanded = !_expanded);
    widget.onExpandedChanged?.call(_expanded);
  }

  static const _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final color = theme.colorScheme.onSurfaceVariant;
    final style = theme.textTheme.bodyMedium!.copyWith(color: color);
    final states = StateColors.of(context);

    // A state icon inside a line of text.
    InlineSpan stateIcon(ItemState state, Color? color) => WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: IconTheme.merge(
        data: IconThemeData(size: 18, color: color ?? style.color),
        child: ItemRow.iconFor(state),
      ),
    );

    Widget tip(IconData icon, InlineSpan text) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 12),
          Expanded(child: Text.rich(text, style: style)),
        ],
      ),
    );

    // "[lead] ☐ new → ☑ done → ☒ failed.[tail]", the states with their icons.
    InlineSpan cycle(String lead, [String? tail]) => TextSpan(
      children: [
        TextSpan(text: '$lead '),
        stateIcon(ItemState.newItem, null),
        TextSpan(text: ' ${l10n.helpStateNew} → '),
        stateIcon(ItemState.done, states.done),
        TextSpan(text: ' ${l10n.helpStateDone} → '),
        stateIcon(ItemState.failed, states.failed),
        TextSpan(
          text: ' ${l10n.helpStateFailed}.${tail == null ? '' : ' $tail'}',
        ),
      ],
    );

    InlineSpan text(String text) => TextSpan(text: text);

    final viewTips = [
      tip(Icons.touch_app_outlined, cycle(l10n.helpTapItem)),
      tip(Icons.lock_open, text(l10n.helpViewMode)),
    ];

    final tips = Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: widget.viewMode
            ? viewTips
            : [
                tip(
                  Icons.touch_app_outlined,
                  cycle(l10n.helpTapBox, l10n.helpLongPress),
                ),
                tip(Icons.keyboard_return, text(l10n.helpEnter)),
                tip(Icons.backspace_outlined, text(l10n.helpBackspace)),
                tip(Icons.add, text(l10n.helpCountsUp)),
                tip(Icons.sell_outlined, text(l10n.helpPrice)),
                tip(Icons.content_paste, text(l10n.helpPaste)),
                tip(Icons.swap_vert, text(l10n.helpReorder)),
                tip(Icons.lock_outline, text(l10n.helpLock)),
                tip(Icons.more_horiz, text(l10n.helpListMenu)),
              ],
      ),
    );

    // A grey band like the list names, set apart from the last list. A
    // Material, so the button's ripple shows on it.
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Material(
        color: ListColors.of(context).header,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            children: [
              TextButton.icon(
                onPressed: _toggle,
                icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more),
                label: Text(l10n.howToUse),
              ),
              AnimatedSize(
                duration: _duration,
                curve: Curves.easeOut,
                alignment: Alignment.topCenter,
                child: _expanded
                    ? tips
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
