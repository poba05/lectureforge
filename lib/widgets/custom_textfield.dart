import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CustomTextfield extends StatefulWidget {
  final IconData icon;
  final String hint;
  final bool ispassword;
  const CustomTextfield({
    super.key,
    required this.icon,
    required this.hint,
    this.ispassword = false,
  });

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        gradient: AppGradients.inputs.withOpacity(0.4),
        borderRadius: BorderRadius.circular(27),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .22),
            blurRadius: 22,
            spreadRadius: -4,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: TextField(
        style: TextStyle(
          color: AppColors.primaryText,
          fontFamily: "Geist",
          fontVariations: const [FontVariation('wght', 300)],
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          prefixIcon: Icon(widget.icon, color: AppColors.muted, size: 20),
          suffixIcon: widget.ispassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  icon: Icon(LucideIcons.eye, color: AppColors.muted, size: 20),
                  splashRadius: 20,
                  tooltip: _obscureText ? 'Show password' : 'Hide password',
                )
              : null,
          hintText: widget.hint,
          hintStyle: TextStyle(
            color: AppColors.muted,
            fontFamily: "Geist",
            fontVariations: const [FontVariation('wght', 300)],
          ),
        ),
        obscureText: widget.ispassword ? _obscureText : false,
      ),
    );
  }
}
