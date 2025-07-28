import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:test_maps/feature/presentation/views/checkout/widgets/address_card.dart';
import 'package:test_maps/feature/presentation/views/checkout/widgets/delivery_time.dart';
import 'package:test_maps/feature/presentation/views/checkout/widgets/payment_method.dart';
import 'package:test_maps/feature/presentation/views/checkout/widgets/payment_summary.dart';

class CheckoutViewBody extends StatelessWidget {
  const CheckoutViewBody({
    super.key,
    required this.latLng,
    required this.address,
  });

  final LatLng latLng;
  final String address;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          AddressCard(latLng: latLng, address: address),
          const SizedBox(height: 16),

          DeliveryTime(),
          const SizedBox(height: 16),

          PaymentMethod(),
          const SizedBox(height: 16),

          PaymentSummary(),
        ],
      ),
    );
  }
}
