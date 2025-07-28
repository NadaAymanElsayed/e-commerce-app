import 'package:flutter/material.dart';
import 'package:markiti_store/features/signup/domain/entities/user_entity.dart';

class AddressInfoRow extends StatelessWidget {
  AddressInfoRow({
    super.key,
    required this.address,
    required this.onChangePressed,
  });

  final String address;
  final VoidCallback onChangePressed;

  final UserEntity userEntity = UserEntity(
    uId: '1',
    fullName: 'Salah',
    userName: 'salahyasser',
    phone: '0 12 345 6789',
    email: 'salah@gmail.com',
  );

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
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(address, style: const TextStyle(fontSize: 14)),
              Text(
                "Mobile: +2${userEntity.phone}",
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: onChangePressed,
          child: const Text("Change", style: TextStyle(color: Colors.blue)),
        ),
      ],
    );
  }
}
