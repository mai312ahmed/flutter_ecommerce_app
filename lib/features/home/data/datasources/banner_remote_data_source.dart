import '../../domain/entities/banner.dart';

abstract class BannerRemoteDataSource {
  Future<List<BannerEntity>> getActiveBanners();
}
