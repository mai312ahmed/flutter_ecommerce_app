import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../cubit/login_cubit.dart';
import 'social_auth_buttons.dart';

class LoginSocialSection extends StatelessWidget {
  const LoginSocialSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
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
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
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
                  context.read<LoginCubit>().loginWithGoogle(),
              onApplePressed: () => context.read<LoginCubit>().loginWithApple(),
            ),
          ],
        );
      },
    );
  }
}
