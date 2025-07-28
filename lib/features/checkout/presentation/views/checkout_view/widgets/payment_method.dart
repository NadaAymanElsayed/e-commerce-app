import 'package:flutter/material.dart';
import 'package:markiti_store/features/checkout/presentation/views/checkout_view/widgets/voucher_code_section.dart';

class PaymentMethod extends StatelessWidget {
  const PaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          'Payment',
          style: TextStyle(
            color: const Color(0xFF001640),
            fontSize: 16,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
        ),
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
              Text(
                'Cash on delivery',
                style: TextStyle(
                  color: const Color(0xFF001640),
                  fontSize: 14,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  height: 1.36,
                ),
              ),
              const Spacer(),
              Text(
                'Change',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: const Color(0xFF3F80FF),
                  fontSize: 14,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  height: 1.36,
                ),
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