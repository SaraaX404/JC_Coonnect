import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

enum PaymentOutcome {
  /// The sheet took the card; the server confirms the charge later.
  submitted,

  /// The user closed the sheet.
  cancelled,

  /// Declined, 3-D Secure failed, or the sheet errored.
  failed,
}

/// Card entry through Stripe's PaymentSheet. Card data never reaches our
/// API; it only hands out the payment's client secret and publishable key.
class StripePayments {
  String? _key;

  Future<PaymentOutcome> pay({
    required String clientSecret,
    required String publishableKey,
    required String merchantName,
  }) async {
    try {
      if (_key != publishableKey) {
        Stripe.publishableKey = publishableKey;
        await Stripe.instance.applySettings();
        _key = publishableKey;
      }
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: merchantName,
        ),
      );
      await Stripe.instance.presentPaymentSheet();
      return PaymentOutcome.submitted;
    } on StripeException catch (e) {
      return e.error.code == FailureCode.Canceled
          ? PaymentOutcome.cancelled
          : PaymentOutcome.failed;
    }
  }
}

final stripePaymentsProvider = Provider<StripePayments>(
  (ref) => StripePayments(),
);
