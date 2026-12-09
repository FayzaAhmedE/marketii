import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

import 'dart:async';

class ResendCodeTimerWidget extends StatefulWidget {
  const ResendCodeTimerWidget({
    super.key,
    required this.seconds,
    required this.onResend,
  });

  final int seconds;
  final VoidCallback onResend;

  @override
  State<ResendCodeTimerWidget> createState() => _ResendCodeTimerWidgetState();
}

class _ResendCodeTimerWidgetState extends State<ResendCodeTimerWidget> {
  late int remainingSeconds;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    remainingSeconds = widget.seconds;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  String get formattedTime {
    final minutes = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canResend = remainingSeconds == 0;
    return Column(
      children: [
        if (!canResend)
          Text(
            formattedTime,
            style: AppTextStyles.bodyMedium16_500.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        if (remainingSeconds == 0)
          Text(
            '00:00',
            style: AppTextStyles.bodyMedium16_500.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: canResend
              ? () {
                  widget.onResend();
                  startTimer();
                }
              : null,
          child: Text(
            AppStrings.resendCode,
            style: AppTextStyles.bodyMedium16_500.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
