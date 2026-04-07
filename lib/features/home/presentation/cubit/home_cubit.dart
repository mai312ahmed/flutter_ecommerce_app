import 'package:flutter/foundation.dart';
import '../../../../core/cubit/base_cubit.dart';
import '../../domain/repositories/banner_repository.dart';
import 'home_state.dart';

class HomeCubit extends BaseCubit<HomeState> {
  final BannerRepository _bannerRepository;

  HomeCubit({required BannerRepository bannerRepository})
    : _bannerRepository = bannerRepository,
      super(const HomeState());

  void changePage(int index) {
    safeEmit(state.copyWith(currentIndex: index));
  }

  Future<void> fetchBanners() async {
    safeEmit(state.copyWith(isLoadingBanners: true));
    try {
      debugPrint('DEBUG: HomeCubit.fetchBanners called');
      final inputBanners = await _bannerRepository.getActiveBanners();
      debugPrint(
        'DEBUG: HomeCubit.fetchBanners received ${inputBanners.length} banners',
      );
      safeEmit(state.copyWith(banners: inputBanners, isLoadingBanners: false));
    } catch (e) {
      debugPrint('DEBUG: HomeCubit.fetchBanners ERROR: $e');
      safeEmit(state.copyWith(isLoadingBanners: false));
    }
  }
}
