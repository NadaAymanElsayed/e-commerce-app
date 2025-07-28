import 'package:flutter/material.dart';

class AddressInfoRow extends StatelessWidget {
  final String address;
  final VoidCallback onChangePressed;

  const AddressInfoRow({
    super.key,
    required this.address,
    required this.onChangePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.location_on_outlined),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Home",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                address,
                style: const TextStyle(fontSize: 14),
              ),
              const Text(
                "Mobile: +20 101 840 3043",
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: onChangePressed,
          child: const Text(
            "Change",
            style: TextStyle(color: Colors.blue),
          ),
        ),
      ],
    );
  }
}