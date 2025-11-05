import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../app/app_colors.dart';
import 'common_text.dart';

/// Common app button used in whole app
class CommonAppButton extends StatelessWidget {
  final String text;
  final VoidCallback onClick;
  final double? margin;
  final bool? showIcon;
  final Color? appColor;
  final Color? backColor;
  final Color? borderColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final Color? textColor;
  final Widget? icon;
  final double? fontSize;
  final int? fontStyle;
  final String? semanticsLabel;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;

  const CommonAppButton(
      {Key? key,
        required this.text,
        required this.onClick,
        this.margin,
        this.showIcon,
        this.backColor,
        this.borderColor,
        this.height,
        this.width,
        this.borderRadius,
        this.textColor,
        this.appColor,
        this.icon,
        this.fontSize,
        this.fontStyle,
        this.textAlign,
        this.semanticsLabel,
        this.fontWeight})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      value: text,
      button: true,
      enabled: true,
      explicitChildNodes: true,
      excludeSemantics: false,
      child: GestureDetector(
        onTap: onClick,
        child: Container(
          decoration: BoxDecoration(
              color: appColor ?? AppColors.appColor,
              borderRadius: BorderRadius.all(Radius.circular(borderRadius??0)),
              border: Border.all(color: borderColor ?? AppColors.appColor, width: 1.w)
          ),
          height: height ?? 48.h,
          width: width ?? double.infinity,
          margin: EdgeInsets.symmetric(horizontal: margin ?? 0),
          alignment: Alignment.center,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              showIcon == true
                  ? icon ??
                  const Icon(
                    Icons.add,
                    color: AppColors.colorWhite,
                  )
                  : const SizedBox(),

              showIcon == true ?SizedBox(width: 8.w,) : const SizedBox(),

              CommonText(semanticsLabel: semanticsLabel ?? text, text: text,textAlign: textAlign, textSize: fontSize ?? 16.sp,fontWeight: FontWeight.w400,color: textColor??AppColors.colorWhite,fontStyle: fontStyle ?? 2,)
            ],
          ),
        ),
      ),
    );
  }
}