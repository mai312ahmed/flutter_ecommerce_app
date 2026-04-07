import 'package:equatable/equatable.dart';

import '../../domain/entities/banner.dart';

class HomeState extends Equatable {
  final int currentIndex;
  final List<BannerEntity> banners;
  final bool isLoadingBanners;

  const HomeState({
    this.currentIndex = 0,
    this.banners = const [],
    this.isLoadingBanners = false,
  });

  HomeState copyWith({
    int? currentIndex,
    List<BannerEntity>? banners,
    bool? isLoadingBanners,
  }) {
    return HomeState(
      currentIndex: currentIndex ?? this.currentIndex,
      banners: banners ?? this.banners,
      isLoadingBanners: isLoadingBanners ?? this.isLoadingBanners,
    );
  }

  @override
  List<Object> get props => [currentIndex, banners, isLoadingBanners];
}
