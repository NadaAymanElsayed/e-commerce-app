import 'package:flutter/material.dart';

class VoucherCodeSection extends StatefulWidget {
  const VoucherCodeSection({super.key});

  @override
  State<VoucherCodeSection> createState() => _VoucherCodeSectionState();
}

class _VoucherCodeSectionState extends State<VoucherCodeSection> {
  final TextEditingController _voucherController = TextEditingController();
  bool _isApplying = false;

  @override
  void dispose() {
    _voucherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white, // White background
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [

          Expanded(
            child: TextField(
              controller: _voucherController,
              decoration: const InputDecoration(
                hintText: 'Enter voucher code',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
                hintStyle: TextStyle(color: Colors.grey),
              ),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),

          Container(
            height: 24,
            width: 1,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            color: Colors.grey.shade300,
          ),

          TextButton(
            onPressed: _isApplying ? null : _applyVoucher,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(50, 30),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: _isApplying
                ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Text(
              'Apply',
              style: TextStyle(
                fontSize: 16,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _applyVoucher() async {
    if (_voucherController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a voucher code')),
      );
      return;
    }

    setState(() => _isApplying = true);

    await Future.delayed(const Duration(seconds: 1));

    setState(() => _isApplying = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Applied voucher: ${_voucherController.text}')),
    );
  }
}

