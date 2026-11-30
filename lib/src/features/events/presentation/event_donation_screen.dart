import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/core/theme/jc_colors.dart';
import 'package:jc_connect_app/src/core/utils/show_toast.dart';
import 'package:jc_connect_app/src/core/widgets/jc_scaffold.dart';
import 'package:jc_connect_app/src/features/events/data/events_repository.dart';
import 'package:jc_connect_app/src/features/events/data/stripe_payments.dart';
import 'package:jc_connect_app/src/features/events/presentation/event_format.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/avatar_stack.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_chip.dart';
import 'package:jc_connect_app/src/features/events/presentation/widgets/event_state_message.dart';
import 'package:material_ui/material_ui.dart';

enum _Step { form, processing, success, failed, confirming }

/// Figma "5 · Donate to an event": the form, Stripe's card sheet, then
/// waiting for the server to confirm the charge (it only marks a donation
/// completed once Stripe tells it so), and the receipt or the decline.
class EventDonationScreen extends ConsumerStatefulWidget {
  const EventDonationScreen({
    super.key,
    required this.id,
    this.pollEvery = const Duration(seconds: 2),
    this.pollAttempts = 15,
  });
  final String id;

  /// How often and how many times to ask whether the payment went through
  /// (about 30 seconds) before showing "We're confirming your payment".
  final Duration pollEvery;
  final int pollAttempts;

  /// Quick amounts in minor units of the event's currency (JMD).
  static const quickAmounts = [100000, 250000, 500000, 1000000];
  static const minMinor = 10000;
  static const maxMinor = 50000000;
  static const messageLength = 300;

  @override
  ConsumerState<EventDonationScreen> createState() =>
      _EventDonationScreenState();
}

class _EventDonationScreenState extends ConsumerState<EventDonationScreen> {
  api.EventDetail? _event;
  ApiException? _loadError;
  int? _quick = EventDonationScreen.quickAmounts[2];
  final _custom = TextEditingController();
  final _message = TextEditingController();
  bool _anonymous = false;
  _Step _step = _Step.form;
  api.Donation? _donation;
  String? _donationId;

  /// Kept only to retry the same attempt after a network error; every new
  /// attempt gets a new key, so a retry can never charge twice.
  String? _idempotencyKey;

  EventsRepository get _events => ref.read(eventsRepositoryProvider);

  @override
  void initState() {
    super.initState();
    _custom.addListener(() => setState(() {}));
    unawaited(_load());
  }

  @override
  void dispose() {
    _custom.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final event = await _events.event(widget.id);
      if (mounted) setState(() => _event = event);
    } on ApiException catch (e) {
      if (mounted) setState(() => _loadError = e);
    }
  }

  /// The custom field as minor units ("2,500.5" → 250050), null when it
  /// isn't a number with at most two decimals.
  static int? parseMinor(String text) {
    final match = RegExp(
      r'^(\d+)(?:\.(\d{0,2}))?$',
    ).firstMatch(text.replaceAll(',', '').trim());
    if (match == null) return null;
    final cents = (match.group(2) ?? '').padRight(2, '0');
    return int.parse(match.group(1)!) * 100 + int.parse(cents);
  }

  int? get _amount => _quick ?? parseMinor(_custom.text);

  String? _amountError(String currency) {
    if (_quick != null || _custom.text.trim().isEmpty) return null;
    final amount = _amount;
    if (amount == null || amount < EventDonationScreen.minMinor) {
      return context.l10n.donationMinimum(
        eventMoney(context, EventDonationScreen.minMinor, currency),
      );
    }
    if (amount > EventDonationScreen.maxMinor) {
      return context.l10n.donationMaximum(
        eventMoney(context, EventDonationScreen.maxMinor, currency),
      );
    }
    return null;
  }

  static String _uuid() {
    final random = Random.secure();
    final b = List<int>.generate(16, (_) => random.nextInt(256));
    b[6] = (b[6] & 0x0f) | 0x40; // version 4
    b[8] = (b[8] & 0x3f) | 0x80; // RFC 4122 variant
    final h = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
    return '${h.substring(0, 8)}-${h.substring(8, 12)}-'
        '${h.substring(12, 16)}-${h.substring(16, 20)}-${h.substring(20)}';
  }

  Future<void> _donate() async {
    final l10n = context.l10n;
    setState(() => _step = _Step.processing);
    final key = _idempotencyKey ??= _uuid();
    final api.StartedDonation started;
    try {
      started = await _events.startDonation(
        widget.id,
        amountMinor: _amount!,
        message: _message.text.trim(),
        anonymous: _anonymous,
        idempotencyKey: key,
      );
    } on ApiException catch (e) {
      if (!e.offline) _idempotencyKey = null;
      if (!mounted) return;
      setState(() => _step = _Step.form);
      showToast(context, eventErrorMessage(context, e), kind: ToastKind.error);
      return;
    }
    _idempotencyKey = null;
    _donationId = started.donation.id;
    final outcome = await ref
        .read(stripePaymentsProvider)
        .pay(
          clientSecret: started.clientSecret,
          publishableKey: started.publishableKey,
          merchantName: l10n.donationMerchant,
        );
    if (!mounted) return;
    switch (outcome) {
      // The pending donation is harmless; it never completes.
      case PaymentOutcome.cancelled:
        setState(() => _step = _Step.form);
      case PaymentOutcome.failed:
        setState(() => _step = _Step.failed);
      case PaymentOutcome.submitted:
        await _poll();
    }
  }

  Future<void> _poll() async {
    setState(() => _step = _Step.processing);
    for (var i = 0; i < widget.pollAttempts; i++) {
      try {
        final donation = await _events.donation(_donationId!);
        if (!mounted) return;
        if (donation.status == api.DonationStatusEnum.completed) {
          return setState(() {
            _donation = donation;
            _step = _Step.success;
          });
        }
        if (donation.status == api.DonationStatusEnum.failed) {
          return setState(() => _step = _Step.failed);
        }
      } on ApiException {
        // A blip while polling; ask again.
      }
      await Future<void>.delayed(widget.pollEvery);
      if (!mounted) return;
    }
    setState(() => _step = _Step.confirming);
  }

  Future<void> _emailReceipt() async {
    final l10n = context.l10n;
    try {
      await _events.emailReceipt(_donationId!);
      if (mounted) showToast(context, l10n.donationReceiptSent);
    } on ApiException catch (e) {
      if (!mounted) return;
      showToast(
        context,
        e.code == 'not_completed'
            ? l10n.donationReceiptNotReady
            : e.message(l10n),
        kind: ToastKind.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final event = _event;
    final Widget body;
    if (event == null) {
      body = _loadError == null
          ? const Center(child: CircularProgressIndicator())
          : EventStateMessage(
              icon: Icons.wifi_off_rounded,
              title: l10n.systemServerErrorTitle,
              message: _loadError!.message(l10n),
              action: l10n.systemTryAgain,
              onAction: () => unawaited(_load()),
            );
    } else {
      body = switch (_step) {
        _Step.form || _Step.processing => _form(event),
        _Step.success => _Success(
          donation: _donation!,
          onBack: () => context.pop(),
          onEmail: _emailReceipt,
        ),
        _Step.failed => _Result(
          icon: Icons.warning_amber_rounded,
          iconColor: JcColors.error,
          title: l10n.donationFailedTitle,
          message: l10n.donationFailedMessage,
          actions: [
            (l10n.systemTryAgain, true, _donate),
            (l10n.donationOtherMethod, false, _donate),
            (l10n.donationCancel, null, () => context.pop()),
          ],
        ),
        _Step.confirming => _Result(
          icon: Icons.hourglass_top_rounded,
          iconColor: JcColors.primary,
          title: l10n.donationConfirmingTitle,
          message: l10n.donationConfirmingMessage,
          actions: [
            (l10n.systemCheckAgain, true, _poll),
            (l10n.donationBackToEvent, false, () => context.pop()),
          ],
        ),
      };
    }
    return PopScope(
      // A payment is in flight; leaving now would lose its result.
      canPop: _step != _Step.processing,
      child: JcScaffold(
        title: l10n.donationTitle,
        background: const ColoredBox(color: JcColors.canvas),
        child: body,
      ),
    );
  }

  Widget _form(api.EventDetail event) {
    final l10n = context.l10n;
    final currency = event.currency;
    final processing = _step == _Step.processing;
    final error = _amountError(currency);
    final valid = _amount != null && error == null;
    return IgnorePointer(
      ignoring: processing,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 32),
        children: [
          _EventSummary(event: event),
          if (event.fundingGoalMinor != null) ...[
            const SizedBox(height: 12),
            _FundingSummary(event: event),
          ],
          const SizedBox(height: 16),
          _Label(l10n.donationChooseAmount),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final amount in EventDonationScreen.quickAmounts)
                EventChip(
                  label: eventMoney(context, amount, currency, whole: true),
                  selected: _quick == amount,
                  onTap: () => setState(() => _quick = amount),
                ),
              EventChip(
                label: l10n.donationCustom,
                selected: _quick == null,
                onTap: () => setState(() => _quick = null),
              ),
            ],
          ),
          if (_quick == null) ...[
            const SizedBox(height: 12),
            _Label(l10n.donationCustomLabel(currency)),
            const SizedBox(height: 6),
            TextField(
              key: const ValueKey('donation-custom'),
              controller: _custom,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: _fieldDecoration(
                hint: l10n.donationAmountHint,
                error: error,
              ),
            ),
          ],
          const SizedBox(height: 16),
          _Label(l10n.donationMessageLabel),
          const SizedBox(height: 6),
          TextField(
            controller: _message,
            minLines: 3,
            maxLines: 5,
            maxLength: EventDonationScreen.messageLength,
            decoration: _fieldDecoration(hint: l10n.donationMessageHint),
          ),
          // ListTile ink needs a Material of its own to paint on.
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            child: SwitchListTile(
              value: _anonymous,
              onChanged: (v) => setState(() => _anonymous = v),
              contentPadding: const EdgeInsets.fromLTRB(12, 0, 4, 0),
              title: Text(
                l10n.donationAnonymous,
                style: const TextStyle(fontSize: 14),
              ),
              subtitle: Text(
                l10n.donationAnonymousHint,
                style: const TextStyle(fontSize: 12, color: JcColors.muted),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 48,
            child: FilledButton.icon(
              key: const ValueKey('donate-button'),
              onPressed: valid && !processing ? _donate : null,
              icon: processing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.volunteer_activism_outlined, size: 18),
              label: Text(
                processing
                    ? l10n.donationProcessing
                    : l10n.donationSubmit(
                        eventMoney(context, _amount ?? 0, currency),
                      ),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: JcColors.primary,
                disabledBackgroundColor: JcColors.primary.withValues(
                  alpha: processing ? 1 : 0.5,
                ),
                disabledForegroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_outline, size: 13, color: JcColors.muted),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  l10n.donationSecure,
                  style: const TextStyle(fontSize: 11, color: JcColors.muted),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  InputDecoration _fieldDecoration({required String hint, String? error}) =>
      InputDecoration(
        hintText: hint,
        errorText: error,
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: JcColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: JcColors.primary),
        ),
      );
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
  );
}

class _EventSummary extends StatelessWidget {
  const _EventSummary({required this.event});
  final api.EventDetail event;

  @override
  Widget build(BuildContext context) {
    const icon = ColoredBox(
      color: Color(0xFFE5EAF2),
      child: Icon(Icons.event, color: JcColors.titleBlue),
    );
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 56,
              height: 56,
              child: event.coverUrl == null
                  ? icon
                  : Image.network(
                      event.coverUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => icon,
                    ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eventCategory(context, event.category),
                  style: const TextStyle(
                    fontSize: 10,
                    color: JcColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  event.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  context.l10n.donationEventLine(
                    eventShortDate(context, event.startsAt),
                    event.location.name,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: JcColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FundingSummary extends StatelessWidget {
  const _FundingSummary({required this.event});
  final api.EventDetail event;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final percent = event.fundingPercent ?? 0;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.donationHelpFund,
                  style: const TextStyle(color: JcColors.navy),
                ),
              ),
              Text(
                l10n.donationPercent(percent),
                style: const TextStyle(
                  color: JcColors.navy,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.eventDetailRaised(
                    eventMoney(context, event.raisedMinor, event.currency),
                  ),
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              Text(
                l10n.eventDetailGoal(
                  eventMoney(context, event.fundingGoalMinor!, event.currency),
                ),
                style: const TextStyle(fontSize: 11, color: JcColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (percent / 100).clamp(0, 1),
            minHeight: 6,
            color: JcColors.primary,
            backgroundColor: JcColors.track,
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          if (event.supporterCount > 0) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                AvatarStack(
                  people: [
                    for (final p in event.supportersPreview)
                      (first: p.firstName, last: p.lastName, url: p.avatarUrl),
                  ],
                  total: event.supporterCount,
                ),
                const SizedBox(width: 6),
                Text(
                  l10n.eventSupporters(event.supporterCount),
                  style: const TextStyle(fontSize: 11, color: JcColors.muted),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Success extends StatelessWidget {
  const _Success({
    required this.donation,
    required this.onBack,
    required this.onEmail,
  });
  final api.Donation donation;
  final VoidCallback onBack;
  final VoidCallback onEmail;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rows = [
      (
        l10n.donationReceiptAmount,
        eventMoney(context, donation.amountMinor, donation.currencyCode),
      ),
      (l10n.donationReceiptEvent, donation.event.title),
      if (donation.cardLast4.isNotEmpty)
        (
          l10n.donationReceiptPayment,
          l10n.donationCard(donation.cardBrand, donation.cardLast4),
        ),
      if (donation.donatedAt != null)
        (
          l10n.donationReceiptDate,
          l10n.eventDetailDateTimeValue(
            eventLongDate(context, donation.donatedAt!),
            TimeOfDay.fromDateTime(donation.donatedAt!.toLocal())
                .format(context),
          ),
        ),
      (l10n.donationReceiptNumber, donation.receiptNumber),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
      children: [
        const Center(
          child: CircleAvatar(
            radius: 32,
            backgroundColor: Color(0xFF22C55E),
            child: Icon(
              Icons.check_circle_outline,
              size: 36,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.donationThanksTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.donationThanksMessage,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13, color: JcColors.muted),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              for (final (label, value) in rows)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          fontSize: 12,
                          color: JcColors.muted,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          value,
                          textAlign: TextAlign.end,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _ResultButton(
          label: l10n.donationBackToEvent,
          filled: true,
          onTap: onBack,
        ),
        const SizedBox(height: 10),
        _ResultButton(
          label: l10n.donationEmailReceipt,
          filled: false,
          onTap: onEmail,
        ),
      ],
    );
  }
}

/// The decline (5.7) and "still confirming" pages: an icon, a message and
/// buttons as (label, filled — null for a plain text button, action).
class _Result extends StatelessWidget {
  const _Result({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.message,
    required this.actions,
  });
  final IconData icon;
  final Color iconColor;
  final String title;
  final String message;
  final List<(String, bool?, VoidCallback)> actions;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(16, 32, 16, 32),
    children: [
      Center(
        child: CircleAvatar(
          radius: 32,
          backgroundColor: iconColor.withValues(alpha: 0.1),
          child: Icon(icon, size: 32, color: iconColor),
        ),
      ),
      const SizedBox(height: 16),
      Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 8),
      Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 13, color: JcColors.muted),
      ),
      const SizedBox(height: 24),
      for (final (label, filled, onTap) in actions) ...[
        if (filled == null)
          TextButton(
            onPressed: onTap,
            style: TextButton.styleFrom(foregroundColor: JcColors.text),
            child: Text(label),
          )
        else
          _ResultButton(label: label, filled: filled, onTap: onTap),
        const SizedBox(height: 10),
      ],
    ],
  );
}

class _ResultButton extends StatelessWidget {
  const _ResultButton({
    required this.label,
    required this.filled,
    required this.onTap,
  });
  final String label;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    );
    return SizedBox(
      height: 44,
      child: filled
          ? FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: JcColors.primary,
                shape: shape,
              ),
              child: Text(label),
            )
          : OutlinedButton(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: JcColors.text,
                side: const BorderSide(color: JcColors.border),
                shape: shape,
              ),
              child: Text(label),
            ),
    );
  }
}
