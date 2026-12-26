import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class TransportScreen extends StatefulWidget {
  const TransportScreen({super.key});

  @override
  State<TransportScreen> createState() => _TransportScreenState();
}

class _TransportScreenState extends State<TransportScreen> {
  final _fromController = TextEditingController(text: 'شارع طرابلس، مصراتة');
  final _toController = TextEditingController(text: 'مطار مصراتة الدولي');
  int _selectedTier = 0;

  static const _tiers = [
    (name: 'اقتصادي', eta: '٤ دقائق', price: 14.0, icon: Icons.directions_car_rounded),
    (name: 'مريح', eta: '٣ دقائق', price: 20.0, icon: Icons.local_taxi_rounded),
    (name: 'عائلي', eta: '٦ دقائق', price: 28.0, icon: Icons.airport_shuttle_rounded),
  ];

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chosen = _tiers[_selectedTier];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'نقل النيزك',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 140,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.map_rounded, size: 46, color: AppColors.primary),
                  SizedBox(height: 8),
                  Text(
                    'أقرب سائق على بُعد ٣ دقائق من موقعك',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _fromController,
            decoration: const InputDecoration(
              labelText: 'نقطة الانطلاق',
              prefixIcon: Icon(Icons.trip_origin_rounded, color: AppColors.primary),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _toController,
            decoration: const InputDecoration(
              labelText: 'الوجهة',
              prefixIcon: Icon(Icons.place_rounded, color: AppColors.danger),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'اختر فئة السيارة',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...List.generate(_tiers.length, (i) {
            final tier = _tiers[i];
            final selected = i == _selectedTier;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Material(
                color: selected ? AppColors.primarySoft : AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: selected ? AppColors.primary : AppColors.cardBorder,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  onTap: () => setState(() => _selectedTier = i),
                  leading: Icon(tier.icon, size: 30, color: AppColors.primaryDark),
                  title: Text(
                    tier.name,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text('الوصول خلال ${tier.eta}'),
                  trailing: Text(
                    '${tier.price.toStringAsFixed(0)} د.ل',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'تم طلب سيارة (${chosen.name}) بتكلفة ${chosen.price.toStringAsFixed(0)} د.ل',
                    ),
                    backgroundColor: AppColors.primaryDark,
                  ),
                );
              },
              child: Text('تأكيد الرحلة (${chosen.price.toStringAsFixed(0)} د.ل)'),
            ),
          ),
        ],
      ),
    );
  }
}
