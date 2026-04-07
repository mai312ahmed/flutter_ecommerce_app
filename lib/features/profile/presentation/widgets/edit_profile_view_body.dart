import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/bloc/app_bloc.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import 'avatar_image_circle.dart';
import '../cubit/profile_cubit.dart';

class EditProfileViewBody extends StatefulWidget {
  const EditProfileViewBody({super.key});

  @override
  State<EditProfileViewBody> createState() => _EditProfileViewBodyState();
}

class _EditProfileViewBodyState extends State<EditProfileViewBody> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    final user = context.read<AppBloc>().state.user;
    _nameController = TextEditingController(text: user?.name);
    _emailController = TextEditingController(text: user?.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if (image != null && context.mounted) {
      context.read<ProfileCubit>().updateProfile(avatar: image.path);
    }
  }

  void _handleSubmit() {
    final cubit = context.read<ProfileCubit>();
    if (cubit.state.status == ProfileStatus.updatingInfo) return;

    if (_formKey.currentState?.validate() ?? false) {
      cubit.updateProfile(
        name: _nameController.text,
        email: _emailController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: ResponsiveHelper.padding(all: 20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                BlocBuilder<AppBloc, AppState>(
                  builder: (context, appState) {
                    return AvatarImageCircle(
                      imagePath: appState.user?.avatar,
                      onTap: () => _pickImage(context),
                    );
                  },
                ),
                SizedBox(height: ResponsiveHelper.height(30)),
                CustomTextField(
                  controller: _nameController,
                  label: 'edit_profile.name_label'.tr(),
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                  validator: Validators.validateName,
                ),
                SizedBox(height: ResponsiveHelper.height(20)),
                CustomTextField(
                  controller: _emailController,
                  label: 'edit_profile.email_label'.tr(),
                  prefixIcon: const Icon(Icons.email_outlined),
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.validateEmail,
                ),
                SizedBox(height: ResponsiveHelper.height(40)),
                CustomButton(
                  text: 'edit_profile.save_changes'.tr(),
                  isLoading: state.status == ProfileStatus.updatingInfo,
                  onPressed: _handleSubmit,
                  width: double.infinity,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
