import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../state/app_state.dart';
import '../widgets/vendor_card.dart';
import 'vendor_detail_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final vendors = state.filteredVendors;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'الأقسام والمطاعم',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  onChanged: state.setSearchQuery,
                  decoration: const InputDecoration(
                    hintText: 'ابحث باسم المطعم أو الوجبة...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChipButton(
                        label: 'الكل',
                        selected: state.selectedServiceId == null,
                        onTap: () => state.selectServiceFilter(null),
                      ),
                      const SizedBox(width: 8),
                      _FilterChipButton(
                        label: 'المطاعم',
                        selected: state.selectedServiceId == 'restaurants',
                        onTap: () => state.selectServiceFilter('restaurants'),
                      ),
                      const SizedBox(width: 8),
                      _FilterChipButton(
                        label: 'المتاجر',
                        selected: state.selectedServiceId == 'stores',
                        onTap: () => state.selectServiceFilter('stores'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: vendors.isEmpty
                ? const Center(
                    child: Text(
                      'لم يتم العثور على نتائج',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                    itemCount: vendors.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final vendor = vendors[index];
                      return VendorCard(
                        vendor: vendor,
                        width: double.infinity,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  VendorDetailScreen(vendor: vendor),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: AppColors.primary,
      backgroundColor: AppColors.surface,
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      ),
      onSelected: (_) => onTap(),
    );
  }
}
