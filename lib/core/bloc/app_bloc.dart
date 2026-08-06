import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/services/storage_service.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/entities/user.dart';
import 'app_event.dart';

import 'package:flutter_ecommerce_app/core/services/notification_service.dart';
import 'package:flutter_ecommerce_app/core/services/product_seeding_service.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:flutter_ecommerce_app/features/wishlist/domain/repositories/wishlist_repository.dart';

part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final AuthRepository _authRepository;
  final StorageService _storageService;
  final WishlistRepository _wishlistRepository;
  final CartRepository _cartRepository;
  final NotificationService _notificationService;
  final ProductSeedingService _productSeedingService;

  AppBloc({
    required AuthRepository authRepository,
    required StorageService storageService,
    required WishlistRepository wishlistRepository,
    required CartRepository cartRepository,
    required NotificationService notificationService,
    required ProductSeedingService productSeedingService,
  }) : _authRepository = authRepository,
       _storageService = storageService,
       _wishlistRepository = wishlistRepository,
       _cartRepository = cartRepository,
       _notificationService = notificationService,
       _productSeedingService = productSeedingService,
       super(const AppState(status: AppStatus.initial)) {
    on<AppStarted>(_onAppStarted);
    on<LoggedIn>(_onLoggedIn);
    on<AppAuthenticated>(_onAppAuthenticated);
    on<LoggedOut>(_onLoggedOut);
    on<OnboardingCompleted>(_onOnboardingCompleted);
  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AppState> emit) async {
    emit(state.copyWith(status: AppStatus.loading));

    try {
      final isFirstTime =
          await _storageService.getData<bool>(StorageKeys.isFirstTime) ?? true;

      if (isFirstTime) {
        emit(
          state.copyWith(status: AppStatus.unauthenticated, isFirstTime: true),
        );
        return;
      }

      final isLoggedIn = await _authRepository.isLoggedIn();

      if (isLoggedIn) {
        final result = await _authRepository.getCurrentUser();
        result.fold(
          (failure) => emit(state.copyWith(status: AppStatus.unauthenticated)),
          (user) {
            emit(state.copyWith(status: AppStatus.authenticated, user: user));
            _syncUserData();
          },
        );
      } else {
        emit(state.copyWith(status: AppStatus.unauthenticated));
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: AppStatus.unauthenticated,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onLoggedIn(LoggedIn event, Emitter<AppState> emit) {
    emit(state.copyWith(status: AppStatus.authenticated, user: event.user));
    _syncUserData();
  }

  void _onAppAuthenticated(AppAuthenticated event, Emitter<AppState> emit) {
    emit(state.copyWith(status: AppStatus.authenticated, user: event.user));
    _syncUserData();
  }

  Future<void> _onLoggedOut(LoggedOut event, Emitter<AppState> emit) async {
    emit(state.copyWith(status: AppStatus.loading));
    await _authRepository.logout();
    emit(state.copyWith(status: AppStatus.unauthenticated));
  }

  Future<void> _onOnboardingCompleted(
    OnboardingCompleted event,
    Emitter<AppState> emit,
  ) async {
    await _storageService.saveData(StorageKeys.isFirstTime, false);
    emit(state.copyWith(isFirstTime: false));
  }

  void _syncUserData() {
    // Seed products first (idempotent — skips if already seeded)
    _productSeedingService.seedProducts().then((_) {
      // Only sync user data after ensuring products exist
      _wishlistRepository.syncWishlist();
      _cartRepository.syncCart();
    }).catchError((e) {
      // If seeding fails, still try to sync
      _wishlistRepository.syncWishlist();
      _cartRepository.syncCart();
    });
    _notificationService.syncNotifications();
  }
}
