// import 'package:flutter/material.dart';
// import 'package:flutter_application/config/theme/app_colors.dart';
// import 'package:flutter_application/config/theme/app_gradients.dart';
// import 'package:flutter_application/core/ui/app_background.dart';
// import 'package:flutter_application/core/ui/snackbar.dart';
// import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:percent_indicator/percent_indicator.dart';

// class CreatingAccountPage extends StatefulWidget {
//   const CreatingAccountPage({super.key});

//   @override
//   State<CreatingAccountPage> createState() => _CreatingAccountPageState();
// }

// class _CreatingAccountPageState extends State<CreatingAccountPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;

//   @override
//   void initState() {
//     super.initState();
//     _initializeAnimation();
//     _triggerAccountCreation();
//   }

//   void _initializeAnimation() {
//     _controller = AnimationController(
//       duration: const Duration(milliseconds: 500),
//       vsync: this,
//     );

//     _animation =
//         Tween<double>(begin: 0.0, end: 0.0).animate(
//           CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//         )..addListener(() {
//           setState(() {});
//         });
//   }

//   void _triggerAccountCreation() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (mounted) {
//         context.read<PersonalizationBloc>().add(CreateAccountEvent());
//       }
//     });
//   }

//   void _updateProgress(double newProgress) {
//     if (!mounted) return;

//     _animation = Tween<double>(
//       begin: _animation.value,
//       end: newProgress,
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

//     _controller.forward(from: 0.0);
//   }

//   void _handleSuccess() {
//     _updateProgress(1.0);
//     Future.delayed(const Duration(milliseconds: 500), () {
//       if (mounted) {
//         context.go('/home');
//       }
//     });
//   }

//   void _handleError(String errorMessage) {
//     _controller.stop();
//     snackBar(context, errorMessage, type: SnackbarType.error);
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<PersonalizationBloc, PersonalizationState>(
//       listener: _handleBlocStateChange,
//       child: Scaffold(
//         body: AppBackground(
//           type: AppBackgroundType.personalization,
//           child: _buildBody(),
//         ),
//       ),
//     );
//   }

//   void _handleBlocStateChange(
//     BuildContext context,
//     PersonalizationState state,
//   ) {
//     switch (state.status) {
//       case PersonalizationStatus.loading:
//         _updateProgress(state.percent);
//         break;
//       case PersonalizationStatus.error:
//         _handleError(state.errorMessage ?? "Creating account failed");
//         break;
//       case PersonalizationStatus.success:
//         _handleSuccess();
//         break;
//       default:
//         break;
//     }
//   }

//   Widget _buildBody() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           _buildProgressIndicator(),
//           const SizedBox(height: 32),
//           _buildLoadingMessage(),
//         ],
//       ),
//     );
//   }

//   Widget _buildProgressIndicator() {
//     final percent = _animation.value;
//     final displayPercent = (percent * 100).toInt();

//     return CircularPercentIndicator(
//       percent: percent,
//       radius: 100.0,
//       lineWidth: 16.0,
//       animation: false,
//       linearGradient: AppGradients.primary,
//       backgroundColor: Colors.grey.shade900,
//       circularStrokeCap: CircularStrokeCap.round,
//       center: Text(
//         '$displayPercent%',
//         style: TextStyle(
//           color: AppColors.textPrimary,
//           fontWeight: FontWeight.w600,
//           fontSize: 24,
//         ),
//       ),
//     );
//   }

//   Widget _buildLoadingMessage() {
//     final loadingMessage = _getLoadingMessage(_animation.value);

//     return Text(
//       loadingMessage,
//       style: TextStyle(fontSize: 18, color: AppColors.textPrimary),
//     );
//   }

//   String _getLoadingMessage(double progress) {
//     if (progress < 0.3) return 'Preparing your data...';
//     if (progress < 0.5) return 'Validating information...';
//     if (progress < 0.7) return 'Creating your account...';
//     if (progress < 0.9) return 'Setting up your profile...';
//     return 'Almost there...';
//   }
// }
