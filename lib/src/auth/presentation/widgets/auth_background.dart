import 'package:flutter/material.dart';
import 'package:prodsc/core/theme/app_theme.dart';

class AuthBackground extends StatelessWidget {
  final String textTitle;
  final String textSubtitle;
  final Widget child;

  const AuthBackground({
    super.key,
    required this.textTitle,
    required this.textSubtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;

    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppTheme.colorPrimary,
                AppTheme.colorSecondary,
              ],
            ),
          ),
        ),
        Positioned(
          top: -100,
          left: -100,
          child: _CircleDecoration(size: 300, opacity: 0.1),
        ),
        Positioned(
          top: 100,
          right: -50,
          child: _CircleDecoration(size: 200, opacity: 0.15),
        ),
        Positioned(
          bottom: -150,
          right: -100,
          child: _CircleDecoration(size: 400, opacity: 0.1),
        ),
        SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: isWeb ? 40 : 20),
                  Container(
                    constraints: BoxConstraints(
                      maxWidth: isWeb ? 500 : double.infinity,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: isWeb ? 40 : 32,
                    ),
                    child: Column(
                      children: [
                        Text(
                          textTitle,
                          style: TextStyle(
                            fontSize: isWeb ? 48 : 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          textSubtitle,
                          style: TextStyle(
                            fontSize: isWeb ? 18 : 16,
                            color: Colors.white.withOpacity(0.9),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: isWeb ? 60 : 40),
                        child,
                        SizedBox(height: isWeb ? 40 : 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CircleDecoration extends StatelessWidget {
  final double size;
  final double opacity;

  const _CircleDecoration({
    required this.size,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
      ),
    );
  }
}
