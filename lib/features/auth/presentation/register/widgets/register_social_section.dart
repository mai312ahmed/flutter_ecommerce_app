import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../cubit/register_cubit.dart';
import '../../login/widgets/social_auth_buttons.dart';

class RegisterSocialSection extends StatelessWidget {
  const RegisterSocialSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        return Column(
          children: [
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: ResponsiveHelper.padding(horizontal: 16),
                  child: Text(
                    'auth.or'.tr(),
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: ResponsiveHelper.fontSize(14),
                    ),
                  ),
                ),
                const Expanded(child: Divider()),
              ],
            ),
            SizedBox(height: ResponsiveHelper.height(24)),
            SocialAuthButtons(
              isGoogleLoading: state.isGoogleLoading,
              isAppleLoading: state.isAppleLoading,
              onGooglePressed: () =>
                  context.read<RegisterCubit>().registerWithGoogle(),
              onApplePressed: () =>
                  context.read<RegisterCubit>().registerWithApple(),
            ),
          ],
        );
      },
    );
  }
}
