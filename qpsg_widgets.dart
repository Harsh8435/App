import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'app_theme.dart';

class GradientShell extends StatelessWidget {
  final Widget child;
  const GradientShell({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF8F6FF), Color(0xFFEDE4FF), Color(0xFFFFFFFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: child,
      );
}

class PremiumCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const PremiumCard({super.key, required this.child, this.padding = const EdgeInsets.all(18)});
  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.82),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: Colors.white.withOpacity(.75)),
          boxShadow: const [BoxShadow(color: Color(0x1E5E2EBF), blurRadius: 28, offset: Offset(0, 16))],
        ),
        child: child,
      ).animate().fadeIn(duration: 450.ms).slideY(begin: .08, end: 0);
}

class QpsgHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  const QpsgHeader({super.key, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(colors: [AppTheme.purple, AppTheme.violet, AppTheme.blue]),
          boxShadow: const [BoxShadow(color: Color(0x405E2EBF), blurRadius: 30, offset: Offset(0, 18))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('QPlus Staffing Globe', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(color: Colors.white70, height: 1.4)),
        ]),
      ).animate().fadeIn(duration: 500.ms).scale(begin: const Offset(.96, .96));
}
