import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pratical_task/app/app_colors.dart';

class CommonAppInput extends StatelessWidget {
  final TextEditingController textEditingController;
  final TextInputType textInputType;
  final bool isPassword;
  final bool isEnable;
  final bool isMobileNumber;
  final bool autofocus;
  final double borderRadius;
  final String hintText;
  final String headerText;
  final String labelText;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final IconData? suffixIcon;
  final Widget? suffixWidget;
  final VoidCallback? onSuffixClick;
  final VoidCallback? onSubmitClick;
  final void Function(String)? onChangeClick;
  final TextInputAction textInputAction;
  final int? maxLength;
  final TextCapitalization textCapitalization;
  final Widget? prefixIcon;
  final InputDecoration? inputDecoration;
  final Color? filledColor;
  final Color? suffixIconColor;
  final Color? borderColor;
  final Color? textColor;
  final Color? hintColor;
  final Color? labelColor;
  final double? height;
  final int? maxLine;
  final int? minLine;
  final bool? isPasswordLength;
  final bool readOnly;
  final FocusNode? focusNode;
  final double? contentPadding;
  final double? contentPaddingVertical;
  final String? valueKey;
  final TextDecoration? decoration;
  final List<TextInputFormatter>? inputFormatters;

  const CommonAppInput({
    super.key,
    required this.textEditingController,
    this.textInputType = TextInputType.text,
    this.isPassword = false,
    this.isMobileNumber = false,
    this.isEnable = true,
    this.isPasswordLength = false,
    this.borderRadius = 15,
    this.hintText = '',
    this.headerText = '',
    this.labelText = '',
    this.hintStyle,
    this.labelStyle,
    this.maxLength,
    this.suffixIcon,
    this.suffixWidget,
    this.onSuffixClick,
    this.onSubmitClick,
    this.onChangeClick,
    this.textInputAction = TextInputAction.next,
    this.textCapitalization = TextCapitalization.none,
    this.prefixIcon,
    this.inputDecoration,
    this.filledColor,
    this.suffixIconColor,
    this.borderColor,
    this.textColor,
    this.hintColor,
    this.labelColor,
    this.height,
    this.maxLine,
    this.minLine,
    this.readOnly = false,
    this.autofocus = false,
    this.focusNode,
    this.contentPadding,
    this.contentPaddingVertical,
    this.valueKey,
    this.decoration,
    this.inputFormatters
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      value: valueKey ?? labelText,
      child: SizedBox(
        height: maxLine != null ? 120.h : height ?? 62.h,
        child: TextFormField(
          controller: textEditingController,
          keyboardType: textInputType,
          obscureText: isPassword,
          enabled: isEnable,
          readOnly: readOnly,
          autofocus: autofocus,
          textCapitalization: textCapitalization,
          textInputAction: textInputAction,
          focusNode: focusNode,
          onChanged: onChangeClick,
          maxLength: maxLength,
          maxLines: maxLine ?? 1,
          minLines: minLine,
          cursorColor: AppColors.appColor,
          inputFormatters: inputFormatters ?? _getInputFormatters(),
          style: TextStyle(
            color: textColor ?? AppColors.colorBlack,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: decoration ?? TextDecoration.none,
          ),
          decoration: inputDecoration ?? _buildDefaultDecoration(),
        ),
      ),
    );
  }

  /// Applies input formatters based on input type flags
  List<TextInputFormatter> _getInputFormatters() {
    if (isPasswordLength == true) {
      return [
        LengthLimitingTextInputFormatter(14),
        FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ];
    } else if (isMobileNumber) {
      return [
        LengthLimitingTextInputFormatter(12),
        FilteringTextInputFormatter.digitsOnly,
      ];
    }
    return [];
  }

  /// Builds the default input decoration if none is provided
  InputDecoration _buildDefaultDecoration() {
    return InputDecoration(
      counterText: "",
      filled: true,
      fillColor: filledColor ?? Colors.transparent,
      labelText: labelText,
      hintText: hintText,
      prefixIcon: prefixIcon,
      hintStyle: hintStyle ??
          TextStyle(
            color: hintColor ?? AppColors.color4D4E50,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
      labelStyle: labelStyle ??
          TextStyle(
            color: labelColor ?? AppColors.color4D4E50,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: TextDecoration.none,
          ),
      contentPadding: EdgeInsets.symmetric(
        vertical: contentPaddingVertical ?? 0.0,
        horizontal: contentPadding ?? 20.w,
      ),
      suffixIcon: _buildSuffixWidget(),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius.r),
        borderSide: BorderSide(color: borderColor ?? AppColors.color4D4E50, width: 1.w),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius.r),
        borderSide: BorderSide(color: borderColor ?? AppColors.color4D4E50.withValues(alpha: 0.7), width: 1.w),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius.r),
        borderSide: BorderSide(color: Colors.transparent, width: 1.w),
      ),
    );
  }

  /// Builds suffix icon or widget if available
  Widget? _buildSuffixWidget() {
    if (suffixIcon != null) {
      return InkResponse(
        radius: 15.r,
        onTap: onSuffixClick,
        child: Icon(
          suffixIcon,
          size: 20.h,
          color: suffixIconColor ?? AppColors.appColor.withValues(alpha: 0.3),
        ),
      );
    } else if (suffixWidget != null) {
      return Padding(
        padding: EdgeInsets.only(left: 5.w),
        child: suffixWidget!,
      );
    }
    return null;
  }
}