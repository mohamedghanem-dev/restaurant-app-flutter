import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../state/app_state.dart';

class ParcelDeliveryScreen extends StatefulWidget {
  const ParcelDeliveryScreen({
    super.key,
    required this.isParcelMode,
  });

  final bool isParcelMode;

  @override
  State<ParcelDeliveryScreen> createState() => _ParcelDeliveryScreenState();
}

class _ParcelDeliveryScreenState extends State<ParcelDeliveryScreen> {
  final _pickupController = TextEditingController(text: 'وسط المدينة، مصراتة');
  final _dropoffController = TextEditingController(text: 'حي السكت، مصراتة');
  final _notesController = TextEditingController();
  String _packageSize = 'صغير';

  double get _estimatedCost => switch (_packageSize) {
        'صغير' => 10.0,
        'متوسط' => 15.0,
        _ => 22.0,
      };

  @override
  void dispose() {
    _pickupController.dispose();
    _dropoffController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.isParcelMode ? 'خدمة الأمانات والطرود' : 'مندوب الدليفري الخاص';
    final subtitle = widget.isParcelMode
        ? 'أرسل طرودك وأماناتك بأمان داخل المدينة'
        : 'اطلب مندوباً خاصاً لتوصيل أي غرض فوراً';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primaryDark, AppColors.primaryMid],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.white.withValues(alpha: 0.18),
                  child: Icon(
                    widget.isParcelMode
                        ? Icons.inventory_2_rounded
                        : Icons.delivery_dining_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'موقع الاستلام',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _pickupController,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.my_location_rounded, color: AppColors.primary),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'موقع التسليم',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _dropoffController,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.location_on_rounded, color: AppColors.danger),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'حجم الشحنة',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Row(
            children: ['صغير', 'متوسط', 'كبير'].map((size) {
              final selected = _packageSize == size;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Center(child: Text(size)),
                    selected: selected,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                    onSelected: (_) => setState(() => _packageSize = size),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          const Text(
            'ملاحظات إضافية',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _notesController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'مثال: يرجى الاتصال عند الوصول للبوابة...',
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(
              children: [
                const Text(
                  'التكلفة التقديرية',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textSecondary,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_estimatedCost.toStringAsFixed(1)} د.ل',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                    color: AppColors.primaryDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final state = AppStateScope.of(context);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'تم تأكيد طلب ${widget.isParcelMode ? 'الأمانات' : 'الدليفري'} إلى ${state.selectedCity}',
                    ),
                    backgroundColor: AppColors.primaryDark,
                  ),
                );
              },
              child: const Text('تأكيد وإرسال الطلب'),
            ),
          ),
        ],
      ),
    );
  }
}
