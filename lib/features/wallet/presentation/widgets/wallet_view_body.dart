import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/wallet_cubit.dart';
import '../cubit/wallet_state.dart';
import 'wallet_loading_widget.dart';
import 'wallet_error_widget.dart';
import 'wallet_loaded_view.dart';

class WalletViewBody extends StatelessWidget {
  const WalletViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WalletCubit, WalletState>(
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: _buildChild(state),
        );
      },
    );
  }

  Widget _buildChild(WalletState state) {
    switch (state.status) {
      case WalletStatus.initial:
        return const SizedBox.shrink(key: ValueKey('initial'));
      case WalletStatus.loading:
        return const WalletLoadingWidget(key: ValueKey('loading'));
      case WalletStatus.error:
        return WalletErrorWidget(
          key: const ValueKey('error'),
          errorMessage: state.errorMessage,
        );
      case WalletStatus.loaded:
        return WalletLoadedView(
          key: const ValueKey('loaded'),
          state: state,
        );
    }
  }
}
