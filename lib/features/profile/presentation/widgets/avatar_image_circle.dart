import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/bloc/app_bloc.dart';
import '../../../../core/bloc/app_event.dart';
import '../../../../core/theme/app_colors_extension.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../cubit/profile_cubit.dart';

class AvatarImageCircle extends StatelessWidget {
  final String? imagePath;
  final VoidCallback? onTap;
  final bool showEditButton;

  const AvatarImageCircle({
    super.key,
    required this.imagePath,
    this.onTap,
    this.showEditButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final size = ResponsiveHelper.radius(120);

    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, profileState) {
        final user = profileState.user;
        if (profileState.status == ProfileStatus.success && user != null) {
          context.read<AppBloc>().add(AppAuthenticated(user));
        }
      },
      builder: (context, profileState) {
        return GestureDetector(
          onTap: (profileState.status == ProfileStatus.updatingImage ||
                  onTap == null)
              ? null
              : onTap,
          child: Stack(
            children: [
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: theme.cardColor, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: (colorsExtension?.shadow ?? Colors.black).withValues(alpha: 0.1),
                      blurRadius: ResponsiveHelper.radius(20),
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _buildImage(context),
                      if (profileState.status == ProfileStatus.updatingImage) ...[
                        Container(color: (colorsExtension?.shadow ?? Colors.black).withValues(alpha: 0.3)),
                        Positioned.fill(
                          child: CircularProgressIndicator(
                            color: theme.colorScheme.onPrimary,
                            strokeWidth: 3,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (showEditButton)
                PositionedDirectional(
                  bottom: size * 0.05,
                  end: size * 0.05,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: theme.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: theme.cardColor, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: (colorsExtension?.shadow ?? Colors.black).withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.camera_alt_rounded,
                      color: theme.colorScheme.onPrimary,
                      size: ResponsiveHelper.radius(18),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildImage(BuildContext context) {
    final path = imagePath;
    if (path != null && path.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: path,
        fit: BoxFit.cover,
        errorWidget: (context, url, error) => _buildPlaceholder(context),
      );
    } else if (path != null && File(path).existsSync()) {
      return Image.file(File(path), fit: BoxFit.cover);
    }
    return _buildPlaceholder(context);
  }

  Widget _buildPlaceholder(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      color: theme.dividerColor.withValues(alpha: 0.2),
      child: Icon(
        Icons.person_rounded,
        size: ResponsiveHelper.radius(60),
        color: theme.hintColor,
      ),
    );
  }
}
