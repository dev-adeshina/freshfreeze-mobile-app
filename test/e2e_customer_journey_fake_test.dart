import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/cart/view_models/cart_view_model.dart';
import 'package:freshfreeze/ui/features/checkout/view_models/checkout_view_model.dart';
import 'package:freshfreeze/ui/features/quotation_requests/view_models/quotation_form_view_model.dart';
import 'package:freshfreeze/data/auth/secure_token_store.dart';

void main() {
  test('fake journey state sequence (client-side only)', () async {
    final cart = CartViewModel();
    cart.addLine(const CartLine(
      id: 'var-1',
      type: CartLineType.product,
      name: 'Beef',
      subtitle: '1kg',
      quantity: 2,
      unitPrice: 1000,
    ));
    expect(cart.itemCount, 2);

    final checkout = CheckoutViewModel();
    checkout.setEligibility(
      isAuthenticated: true,
      cartValid: true,
      hasAddress: true,
      hasActiveZone: true,
      hasDeliveryWindow: true,
    );
    expect(checkout.canProceed, isTrue);

    final quotation = QuotationFormViewModel();
    quotation.setSubject('Subject here');
    quotation.setRequestDetails('Request details long enough');
    expect(quotation.validate(), isTrue);

    final store = InMemorySecureTokenStore();
    await store.write('tok');
    expect(await store.read(), 'tok');
  });
}
