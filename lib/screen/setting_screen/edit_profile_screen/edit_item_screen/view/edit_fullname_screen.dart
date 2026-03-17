
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:go_router/go_router.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/profile_screen/profile_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/edit_profile_screen/edit_profile_screen.dart';
class EditFullnameScreen extends StatelessWidget {
  const EditFullnameScreen({super.key,
  
  });



  @override
  Widget build(BuildContext context) {
    return EditFullnameView(
      );
  }
}

class EditFullnameView extends StatefulWidget {
  const EditFullnameView({
   
    super.key,
  });


  @override
  State<EditFullnameView> createState() => _EditFullnameViewState();
}

class _EditFullnameViewState extends State<EditFullnameView> {
  late ValueNotifier<String> _initialValue;
  late TextEditingController _valueController;

  String _infoChangeType ="full name";

  @override
  void initState() {
    super.initState();
    final user = context.read<ProfileBloc>().state.user;
    _initialValue = ValueNotifier(user?.fullname ?? '');
    _valueController = TextEditingController(text: user?.fullname);

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   _infoChangeType = widget.infoType == ProfileEditInfoType.fullName
    //       ? context.l10n.nameText.toLowerCase()
    //       : context.l10n.usernameText.toLowerCase();
    // });
  }

  @override
  void dispose() {
    _initialValue.dispose();
    _valueController.dispose();
    super.dispose();
  }

  void _confirmInfoEditing() {
    late VoidCallback fn;
    late final value = _valueController.text.trim();
    if (value.isEmpty) return;
    
      fn = () => context.read<EditProfileBloc>().add(
            ProfileUpdatedRequest(
              fullname: value,
            ),
          );
   
  //  showAlertDialog(context: context
   
  //  )
    context.confirmAction(
      fn: () {
        fn();
        context.pop();
      },
      title:
          context.l10n.profileInfoEditConfirmationText(value, _infoChangeType),
      content: context.l10n.profileInfoChangePeriodText(_infoChangeType, 14),
      yesText: context.l10n.changeText,
      noText: context.l10n.cancelText,
      yesTextStyle: context.labelLarge?.apply(color: AppColors.blue),
    );
  }

  @override
  Widget build(BuildContext context) {
    final desc ="Please enter your full name. You can change it later.";
    return AppScaffold(
      appBar: AppBar(
        title: Text(context.l10n.fullName),
        centerTitle: false,
        elevation: 0,
        actions: [
          AnimatedBuilder(
            animation: Listenable.merge([_initialValue, _valueController]),
            builder: (context, _) {
              final empty = _valueController.text.trim().isEmpty;

              return IconButton(
                icon: const Icon(Icons.check, size: AppSize.iconSize),
                onPressed: empty
                    ? null
                    : _valueController.text.trim() == _initialValue.value
                        ? () => context.pop()
                        : _confirmInfoEditing,
                color: AppColors.blue,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: AppConstrainedScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Column(
            children: <Widget>[
              TextFormField(
                controller: _valueController,
                decoration: InputDecoration(
                  labelText: context.l10n.fullName,
                  border: const OutlineInputBorder(),
                  counter: Text(
                      '${_valueController.text.trim().length}/30'),
                ),
                maxLength: 30,
                autofocus: true,
                onChanged: (value) {
                  setState(() {
                    // Update the state to reflect changes in the text field
                  });
                },
              ),
              if (desc.isNotEmpty) ...[
                SizedBox(height: AppSpacing.md),
                Text(
                  desc,
                  style: context.bodyMedium?.apply(color: AppColors.grey),
                ),
              ],
            ].spacerBetween(height: AppSpacing.md),
          ),
        ),
      ),
    );
  }
}
