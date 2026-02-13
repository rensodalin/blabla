import 'package:flutter/material.dart';
import '../../theme/theme.dart';

enum BlaButtonType { primary, secondary }

class BlaButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final BlaButtonType type;
  final IconData? icon;

  const BlaButton({
    super.key, 
    required this.label,
    required this.onPressed,
    this.type = BlaButtonType.primary,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    // use to define color base on button type
    final bool isPrimary = type == BlaButtonType.primary;
    final bool isDisabled = onPressed == null;

    final Color backgroundColor = isDisabled ? BlaColors.disabled
        : (isPrimary ? BlaColors.primary : BlaColors.white);

    final Color foregroundColor = isDisabled ? BlaColors.neutralLighter
        : (isPrimary ? BlaColors.white : BlaColors.primary);

    final BorderSide? border = (!isPrimary && !isDisabled) ? BorderSide(color: BlaColors.greyLight, width: 1)
        : null;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        side: border ?? BorderSide.none,
        padding: const EdgeInsets.symmetric(vertical: BlaSpacings.m),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(BlaSpacings.radius),
        ),
      ),
      child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                if (icon != null)
                  Icon(icon, size: 24, color: foregroundColor),
                
                if (icon != null)
                  const SizedBox(width: BlaSpacings.s),
                
                Text(
                  label,
                  style: BlaTextStyles.button.copyWith(
                    color: foregroundColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),

        ],
      ),
    );
  }
}
