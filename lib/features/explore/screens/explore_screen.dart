import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/core/widgets/shimmer_loading.dart';
import 'package:chef_ai/features/explore/provider/explore_provider.dart';
import 'package:chef_ai/features/explore/widgets/country_card.dart';
import 'package:chef_ai/features/explore/widgets/explore_search_bar.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<ExploreProvider>();
      if (provider.state.name == 'initial') {
        provider.loadCountries();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExploreProvider>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ExploreSearchBar(
                controller: _searchController,
                onChanged: provider.searchCountries,
                onClear: provider.clearSearch,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(child: _buildBody(context, provider)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('explore'),
            style: AppTextStyles.displayMedium.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            context.tr('explore_subtitle'),
            style: AppTextStyles.bodyMedium.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, ExploreProvider provider) {
    if (provider.isLoading) return const CountryGridSkeleton();
    if (provider.hasError) return _buildError(context, provider);
    if (provider.filteredCountries.isEmpty) return _buildEmpty(context);
    return _buildGrid(provider);
  }

  Widget _buildError(BuildContext context, ExploreProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline_rounded,
            color: context.colors.error,
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            context.tr('failed_load_countries'),
            style: AppTextStyles.headingMedium.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            provider.errorMessage ?? context.tr('unknown_error'),
            style: AppTextStyles.bodySmall.copyWith(
              color: context.colors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: provider.loadCountries,
            icon: const Icon(Icons.refresh_rounded),
            label: Text(context.tr('try_again')),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            color: context.colors.textSecondary,
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            context.tr('no_countries_found'),
            style: AppTextStyles.headingMedium.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.tr('try_different_search'),
            style: AppTextStyles.bodySmall.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(ExploreProvider provider) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.0,
      ),
      itemCount: provider.filteredCountries.length,
      itemBuilder: (context, index) {
        final country = provider.filteredCountries[index];
        return CountryCard(
          country: country,
          onTap: () => context.push(
            AppRouter.countryRecipes,
            extra: country,
          ),
        );
      },
    );
  }
}
