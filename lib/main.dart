import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:web_dasboard_app/features/auth/pages/auth_page.dart';

void main()=>runApp(ShadApp(
  home: AuthPage(),
  theme: ShadThemeData(
    breakpoints: ShadBreakpoints(
      tn: 0, // tiny
      sm: 640, // small
      md: 768, // medium
      lg: 1024, // large
      xl: 1280, // extra large
      xxl: 1536, // extra extra large
    ),
  ),
));