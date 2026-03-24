import 'package:riverpod_app/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_app/core/widgets/app_toast.dart';
import '../theme/app_text_style.dart';
import '../theme/my_colors.dart';

class UiHelper {
  static void showSnakeBar({
    required String message,
    required BuildContext context,
    required AppToastType type,
  }) {
    AppToast.show(
      context: context,
      message: message,
      type: type,
    );
  }

  static BoxShadow shadow(BuildContext context) {
    return BoxShadow(
      color: MyColors.purpleNormal.withValues(alpha: 0.3),
      spreadRadius: -2,
      blurRadius: 15,
      offset: const Offset(0, 4),
    );
  }

  // Glass effect shadow for premium look
  static BoxShadow glassShadow() {
    return BoxShadow(
      color: MyColors.greyDarker.withValues(alpha: 0.1),
      spreadRadius: 0,
      blurRadius: 20,
      offset: const Offset(0, 8),
    );
  }

  static void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        backgroundColor: const Color(0xFF1C1C24),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: MyColors.redNormal.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.logout_rounded,
                  color: MyColors.redNormal,
                  size: 32.sp,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'تأكيد تسجيل الخروج',
                style: AppTextStyle.bold18(context),
              ),
              SizedBox(height: 12.h),
              Text(
                'هل أنت متأكد من رغبتك في تسجيل الخروج من النظام؟',
                textAlign: TextAlign.center,
                style: AppTextStyle.medium14(context).copyWith(
                  color: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.color
                      ?.withValues(alpha: 0.7),
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      text: 'إلغاء',
                      onPressed: () => Navigator.pop(context),
                      backgroundColor: Colors.white.withValues(alpha: 0.1),
                      textColor: Colors.white,
                      fixedSize: false,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: PrimaryButton(
                      text: 'خروج',
                      onPressed: () {
                        Navigator.pop(context);
                        // context.read<AppCubit>().logout();
                      },
                      backgroundColor: MyColors.redNormal,
                      fixedSize: false,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
