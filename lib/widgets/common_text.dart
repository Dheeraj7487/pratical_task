import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../app/app_colors.dart';

class CommonText extends StatelessWidget {
  final String text;
  final double? textSize;
  final Color? color;
  final TextDecoration? decoration;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final int? fontStyle;
  final bool? isToolType;
  final String? toolTypeMessage;
  final double? wordSpacing;
  final double? textHeight;
  final String? semanticsLabel;

  const CommonText(
      {super.key,
        required this.text,
        this.textSize,
        this.fontStyle = 1,
        this.color,
        this.decoration,
        this.fontWeight,
        this.textAlign,
        this.overflow,
        this.toolTypeMessage,
        this.isToolType,
        this.wordSpacing,
        this.maxLines,
        this.textHeight,
        this.semanticsLabel
      });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        RichText(
            textAlign: textAlign ?? TextAlign.start,
            overflow: overflow ?? TextOverflow.clip,
            softWrap: true,

            maxLines: maxLines,
            text: TextSpan(
                style:
                TextStyle(color: color?? AppColors.textColor, fontSize: textSize ?? 16.sp, decoration: decoration, fontWeight: fontWeight,height: textHeight),
                children: [
                  TextSpan(text: text, semanticsLabel: semanticsLabel ?? text),
                  WidgetSpan(child: SizedBox(width: isToolType !=null ? 10.w : 0.w,)),
                ]
            )
        ),
      ],
    );
  }
}