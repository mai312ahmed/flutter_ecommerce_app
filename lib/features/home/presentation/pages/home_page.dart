import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/notifications/presentation/cubit/notifications_cubit.dart';
import '../widgets/home_view_body.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeView();
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: ResponsiveHelper.width(200)),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'app_title'.tr(),
              style: TextStyle(fontSize: ResponsiveHelper.fontSize(22)),
            ),
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.pushNamed(context, AppRouter.search),
          ),
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              int count = 0;
              if (state.status == NotificationsStatus.loaded) {
                count = state.unreadCount;
              }
              return Badge.count(
                count: count,
                isLabelVisible: count > 0,
                alignment: const Alignment(0.6, -0.6),
                child: IconButton(
                  icon: const Icon(Icons.notifications_none_outlined),
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRouter.notifications),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Navigator.pushNamed(context, AppRouter.favorites),
          ),
        ],
      ),
      body: const HomeViewBody(),
    );
  }
}
