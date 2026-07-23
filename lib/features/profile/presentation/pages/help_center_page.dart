import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = [
      {'question': 'help_center.faq_1_q', 'answer': 'help_center.faq_1_a'},
      {'question': 'help_center.faq_2_q', 'answer': 'help_center.faq_2_a'},
      {'question': 'help_center.faq_3_q', 'answer': 'help_center.faq_3_a'},
      {'question': 'help_center.faq_4_q', 'answer': 'help_center.faq_4_a'},
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('help_center.title'.tr()),
        centerTitle: true,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
      ),
      body: ListView(
        padding: ResponsiveHelper.padding(all: 16),
        children: [
          Container(
            padding: ResponsiveHelper.padding(all: 20),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
              border: Border.all(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.headset_mic,
                  size: ResponsiveHelper.radius(48),
                  color: Theme.of(context).primaryColor,
                ),
                SizedBox(height: ResponsiveHelper.height(12)),
                Text(
                  'help_center.contact_support'.tr(),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                SizedBox(height: ResponsiveHelper.height(8)),
                Text(
                  'help_center.support_desc'.tr(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: ResponsiveHelper.height(16)),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRouter.chat);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  ),
                  child: Text(
                    'help_center.start_chat'.tr(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(24)),

          Text(
            'help_center.faq_title'.tr(),
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: ResponsiveHelper.height(16)),

          ...faqs.map(
            (faq) => Card(
              margin: EdgeInsets.only(bottom: ResponsiveHelper.height(12)),
              color: Theme.of(context).cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ResponsiveHelper.radius(12),
                ),
                side: BorderSide(
                  color: Theme.of(context).dividerColor.withValues(alpha: 0.15),
                ),
              ),
              child: ExpansionTile(
                iconColor: Theme.of(context).primaryColor,
                collapsedIconColor: Theme.of(context).hintColor,
                title: Text(
                  (faq['question'] as String).tr(),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).textTheme.titleMedium?.color,
                  ),
                ),
                children: [
                  Padding(
                    padding: ResponsiveHelper.padding(all: 16),
                    child: Text(
                      (faq['answer'] as String).tr(),
                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
