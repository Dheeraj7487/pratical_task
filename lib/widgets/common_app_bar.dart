import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../app/app_colors.dart';
import 'common_text.dart';

class CommonAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String text;
  final VoidCallback? onBackClick;
  final VoidCallback? onTitleTap;
  final double? margin;
  final double? appbarHeight;
  final double? elevation;
  List<Widget>? actions;
  final bool? isLeading;
  final bool? isTitleWidget;
  final String? semanticsLabel;
  Widget? titleWidget;

  CommonAppbar({Key? key, required this.text,this.semanticsLabel, this.onBackClick,this.isLeading = true,this.isTitleWidget = false,this.titleWidget, this.margin, this.elevation, this.onTitleTap, this.appbarHeight,this.actions}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: AppBar(
        elevation: elevation??0,titleSpacing: 0,
        backgroundColor: AppColors.appColor,
        leading: isLeading! ? IconButton(
          icon:  Icon(Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios_new),
          onPressed: onBackClick ?? (){Get.back();},
        ) : const SizedBox(),
        leadingWidth:  isLeading! ? 55.w : 20.w,
        // systemOverlayStyle: SystemUiOverlayStyle(
        // statusBarColor: AppColors.to.appColor,
        // systemNavigationBarDividerColor: AppColors.colorWhite,
        // systemNavigationBarColor: AppColors.to.appColor,
        // ),
        title: isTitleWidget == false ? CommonText(
          semanticsLabel: semanticsLabel ?? text,
          text: text.toUpperCase(),maxLines: 1,overflow: TextOverflow.ellipsis,color: AppColors.colorWhite,textSize: 18.sp,)  : titleWidget,
        centerTitle: false,
        actions: actions,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(60.h);
}