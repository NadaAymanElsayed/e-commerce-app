import 'package:flutter/material.dart';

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
          const Text(
            'Payment',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF001640),
              fontFamily: 'Poppins',
            ),
          ),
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

                    Text(
                      'Suptotal (3 items)',
                      style: TextStyle(
                        color: Color(0xFF51526B) /* navy */,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        height: 1.36,
                      ),
                    ),

                    Text(
                      'EGP 1,120,00',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Color(0xFF51526B) /* navy */,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        height: 1.36,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [

                    Text(
                      'Delivery Fees',
                      style: TextStyle(
                        color: Color(0xFF67687E) /* gray_scale */,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        height: 1.36,
                      ),
                    ),

                    Text(
                      'EGP 10,00',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Color(0xFF67687E) /* gray_scale */,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        height: 1.36,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                const Divider(color: Color(0xFFE0E7FF)),
                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [

                    Text(
                      'Total',
                      style: TextStyle(
                        color: Color(0xFF001640),
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        height: 1.36,
                      ),
                    ),

                    Text(
                      'EGP 1,130,00',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Color(0xFF001640),
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        height: 1.36,
                      ),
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
              onPressed: () {},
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
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  height: 1.36,
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}

