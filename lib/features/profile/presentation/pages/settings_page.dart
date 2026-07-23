import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/theme/cubit/theme_cubit.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'profile.settings'.tr()),
      body: SingleChildScrollView(
        padding: ResponsiveHelper.padding(all: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(context, 'settings.general'.tr()),
            const SizedBox(height: 12),
            _buildLanguageOption(context),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'settings.appearance'.tr()),
            const SizedBox(height: 12),
            _buildThemeOption(context),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'settings.data_management'.tr()),
            const SizedBox(height: 12),
            _buildClearCacheOption(context),
          ],
        ),
      ),
    );
  }

  Widget _buildClearCacheOption(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return _buildContainer(
      context,
      child: ListTile(
        leading: Icon(
          Icons.delete_sweep_outlined,
          color: colorsExtension?.warning ?? Colors.orange,
        ),
        title: Text(
          'settings.clear_product_cache'.tr(),
          style: TextStyle(fontSize: ResponsiveHelper.fontSize(16)),
        ),
        trailing: Icon(Icons.chevron_right),
        onTap: () => _confirmClearCache(context),
      ),
    );
  }

  void _confirmClearCache(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('settings.clear_product_cache_title'.tr()),
        content: Text('settings.clear_product_cache_desc'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('common.cancel'.tr()),
          ),
          TextButton(
            onPressed: () {
              sl<ProductCubit>().clearCache();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('settings.cache_cleared'.tr())),
              );
            },
            child: Text(
              'common.confirm'.tr(),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: ResponsiveHelper.fontSize(18),
        fontWeight: FontWeight.bold,
        color: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildContainer(BuildContext context, {required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withValues(alpha: 0.05),
            blurRadius: ResponsiveHelper.radius(10),
            offset: Offset(0, ResponsiveHelper.height(4)),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildLanguageOption(BuildContext context) {
    return _buildContainer(
      context,
      child: RadioGroup<Locale>(
        groupValue: context.locale,
        onChanged: (val) {
          if (val != null) context.setLocale(val);
        },
        child: Column(
          children: [
            _buildRadioTile<Locale>(
              context,
              title: 'English',
              value: const Locale('en'),
            ),
            Divider(height: 1, indent: ResponsiveHelper.width(16)),
            _buildRadioTile<Locale>(
              context,
              title: 'العربية',
              value: const Locale('ar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeOption(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return _buildContainer(
          context,
          child: RadioGroup<ThemeMode>(
            groupValue: state.themeMode,
            onChanged: (val) {
              if (val != null) context.read<ThemeCubit>().setTheme(val);
            },
            child: Column(
              children: [
                _buildRadioTile<ThemeMode>(
                  context,
                  title: 'settings.theme_system'.tr(),
                  value: ThemeMode.system,
                ),
                Divider(height: 1, indent: ResponsiveHelper.width(16)),
                _buildRadioTile<ThemeMode>(
                  context,
                  title: 'settings.theme_light'.tr(),
                  value: ThemeMode.light,
                ),
                Divider(height: 1, indent: ResponsiveHelper.width(16)),
                _buildRadioTile<ThemeMode>(
                  context,
                  title: 'settings.theme_dark'.tr(),
                  value: ThemeMode.dark,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRadioTile<T>(
    BuildContext context, {
    required String title,
    required T value,
  }) {
    return RadioListTile<T>(
      value: value,
      activeColor: Theme.of(context).primaryColor,
      title: Text(
        title,
        style: TextStyle(fontSize: ResponsiveHelper.fontSize(16)),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.width(16),
      ),
    );
  }
}
