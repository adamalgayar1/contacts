import 'dart:async';

import 'package:contact/core/theme/app_images.dart';
import 'package:contact/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'core/theme/app_color.dart';

class SplashScreen extends StatefulWidget {

  static const String routeName = '/';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3),(){
      Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (route) => false,);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backGroundColor,
      body: Align(alignment: Alignment.center,child: SvgPicture.asset(AppImages.route,width: 180,height: 60,)),
    );
  }
}
