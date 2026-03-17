// import 'package:app_ui/app_ui.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:rednotejcy/auth/sign_up/cubit/sign_up_cubit.dart';
// import 'package:rednotejcy/l10n/l10n.dart';
// import 'package:shared/shared.dart';

// class BioTextField extends StatefulWidget {
//   const BioTextField({super.key});

//   @override
//   State<BioTextField> createState() => _BioTextFieldState();
// }

// class _BioTextFieldState extends State<BioTextField> {
//   final _debouncer = Debouncer();
//   final _focusNode = FocusNode();

//   @override
//   void initState() {
//     super.initState();
//     final cubit = context.read<SignUpCubit>();
//     _focusNode.addListener(() {
//       if (!_focusNode.hasFocus) {
//         cubit.onBioUnfocused();
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _debouncer.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isLoading = context
//         .select((SignUpCubit cubit) => cubit.state.submissionStatus.isLoading);
//     final bioError = context
//         .select((SignUpCubit cubit) => cubit.state.bio.errorMessage);
//     return AppTextField(
//       filled: true,
//       focusNode: _focusNode,
//       hintText: context.l10n.bioText,
//       textInputAction: TextInputAction.next,
//       enabled: !isLoading,
//       onChanged: (v) => _debouncer.run(
//         () => context.read<SignUpCubit>().onBioChanged(v),
//       ),
//       errorMaxLines: 3,
//       errorText: bioError,
//     );
//   }
// }
