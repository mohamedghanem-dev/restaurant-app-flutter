import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../state/app_state.dart';
import '../widgets/vendor_card.dart';
import 'vendor_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final favorites = state.favoriteVendors;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 100),
        children: [
          const Text(
            'المفضلة',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          if (favorites.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 60),
              child: Column(
                children: const [
                  Icon(
                    Icons.favorite_border_rounded,
                    size: 54,
                    color: AppColors.textMuted,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'قائمة المفضلة فارغة',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'اضغط على أيقونة القلب لحفظ مطاعمك المفضلة',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            )
          else
            ...favorites.map(
              (vendor) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: VendorCard(
                  vendor: vendor,
                  width: double.infinity,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => VendorDetailScreen(vendor: vendor),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
