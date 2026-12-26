import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../state/app_state.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _promoController = TextEditingController();
  String _selectedPayment = 'الدفع عند الاستلام';

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'سلة المشتريات',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (state.cartItems.isNotEmpty)
            TextButton(
              onPressed: state.clearCart,
              child: const Text(
                'إفراغ',
                style: TextStyle(
                  color: AppColors.danger,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
      body: state.cartItems.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 88,
                      height: 88,
                      decoration: const BoxDecoration(
                        color: AppColors.primarySoft,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        size: 42,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'سلتك فارغة حالياً',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'أضف وجباتك أو مشترياتك المفضلة من المطاعم والمتاجر',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...state.cartItems.map(
                  (item) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            item.menuItem.imageAsset,
                            width: 68,
                            height: 68,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.menuItem.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.vendorName,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${item.lineTotal.toStringAsFixed(1)} د.ل',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => state.updateCartQuantity(
                                item.menuItem.id,
                                -1,
                              ),
                              icon: const Icon(
                                Icons.remove_circle_outline_rounded,
                                color: AppColors.primary,
                              ),
                            ),
                            Text(
                              '${item.quantity}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                            IconButton(
                              onPressed: () => state.updateCartQuantity(
                                item.menuItem.id,
                                1,
                              ),
                              icon: const Icon(
                                Icons.add_circle_rounded,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _promoController,
                        decoration: const InputDecoration(
                          hintText: 'كود الخصم (جرب NEZAK20)',
                          prefixIcon: Icon(Icons.local_offer_outlined),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        final ok = state.applyPromoCode(_promoController.text);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              ok
                                  ? 'تم تفعيل خصم ٢٠٪ بنجاح!'
                                  : 'كود الخصم غير صالح',
                            ),
                            backgroundColor:
                                ok ? AppColors.primary : AppColors.danger,
                          ),
                        );
                      },
                      child: const Text('تطبيق'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'طريقة الدفع',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(
                            value: 'الدفع عند الاستلام',
                            label: Text('كاش عند الاستلام'),
                            icon: Icon(Icons.payments_outlined),
                          ),
                          ButtonSegment(
                            value: 'محفظة النيزك',
                            label: Text('محفظة النيزك'),
                            icon: Icon(Icons.account_balance_wallet_outlined),
                          ),
                        ],
                        selected: {_selectedPayment},
                        onSelectionChanged: (val) {
                          setState(() => _selectedPayment = val.first);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    children: [
                      _SummaryRow(
                        label: 'المجموع الفرعي',
                        value: '${state.cartSubtotal.toStringAsFixed(1)} د.ل',
                      ),
                      if (state.cartDiscount > 0) ...[
                        const SizedBox(height: 8),
                        _SummaryRow(
                          label: 'الخصم (NEZAK20)',
                          value:
                              '-${state.cartDiscount.toStringAsFixed(1)} د.ل',
                          valueColor: AppColors.primary,
                        ),
                      ],
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'رسوم التوصيل',
                        value: state.cartDeliveryFee == 0
                            ? 'مجاني'
                            : '${state.cartDeliveryFee.toStringAsFixed(1)} د.ل',
                        valueColor: state.cartDeliveryFee == 0
                            ? AppColors.primary
                            : null,
                      ),
                      const Divider(height: 22),
                      _SummaryRow(
                        label: 'الإجمالي النهائي',
                        value: '${state.cartTotal.toStringAsFixed(1)} د.ل',
                        isBold: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final order = state.placeOrder(
                        address: state.selectedCity,
                        paymentMethod: _selectedPayment,
                      );
                      if (order == null) return;
                      showDialog<void>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const CircleAvatar(
                                radius: 34,
                                backgroundColor: AppColors.primarySoft,
                                child: Icon(
                                  Icons.check_rounded,
                                  size: 40,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'تم استلام طلبك بنجاح!',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'رقم الطلب ${order.id} قيد التجهيز الآن وسنبلغك فور تحرك المندوب.',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 18),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.of(ctx).pop();
                                    Navigator.of(context).pop();
                                    state.setTabIndex(1);
                                  },
                                  child: const Text('تتبع الطلب'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    child: Text(
                      'تأكيد الطلب (${state.cartTotal.toStringAsFixed(1)} د.ل)',
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
            color: isBold ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 17 : 14,
            fontWeight: isBold ? FontWeight.w900 : FontWeight.w700,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
