import 'package:flutter/material.dart';
import 'package:markiti_store/core/utils/app_styles.dart';
import 'package:markiti_store/features/checkout/presentation/views/checkout_view/widgets/voucher_code_section.dart';

class PaymentMethod extends StatelessWidget {
  const PaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Payment', style: AppStyles.semiBold16),
        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                width: 1,
                color: const Color(0xB2B2CCFF) /* rect */,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Row(
            children: [
              Icon(Icons.money, color: const Color(0xFF001640)),
              const SizedBox(width: 16),

              Text('Cash on delivery', style: AppStyles.medium14),
              const Spacer(),

              Text(
                'Change',
                textAlign: TextAlign.right,
                style: AppStyles.medium14.copyWith(color: Colors.blue),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        VoucherCodeSection(),
      ],
    );
  }
}