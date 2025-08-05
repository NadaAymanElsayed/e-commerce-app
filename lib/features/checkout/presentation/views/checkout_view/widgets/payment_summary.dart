import 'package:flutter/material.dart';
import 'package:markiti_store/core/helper_functions/build_snack_bar.dart';
import 'package:markiti_store/core/utils/app_styles.dart';

class PaymentSummary extends StatelessWidget {
  const PaymentSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Payment', style: AppStyles.semiBold16),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xFFE0E7FF)),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Suptotal (3 items)', style: AppStyles.medium14),

                    Text(
                      'EGP 1,120,00',
                      textAlign: TextAlign.right,
                      style: AppStyles.medium14,
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Delivery Fees', style: AppStyles.medium14),

                    Text(
                      'EGP 10,00',
                      textAlign: TextAlign.right,
                      style: AppStyles.medium14,
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                const Divider(color: Color(0xFFE0E7FF)),
                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Total', style: AppStyles.medium14),

                    Text(
                      'EGP 1,130,00',
                      textAlign: TextAlign.right,
                      style: AppStyles.medium14,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                buildSnackBar(
                  context,
                  'Your order has been placed successfully',
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F80FF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Place Order',
                textAlign: TextAlign.center,
                style: AppStyles.medium18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
