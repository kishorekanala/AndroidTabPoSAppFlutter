import 'package:flutter/material.dart';
import '../theme/pos_theme.dart';

/// A styled Material button matching the Android POS button styles.
class PosButton extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final IconData? icon;
  final VoidCallback onPressed;
  final bool outlined;

  const PosButton({
    super.key,
    required this.label,
    required this.backgroundColor,
    this.icon,
    required this.onPressed,
    this.outlined = false,
  });

  // Named constructors matching Android styles
  factory PosButton.green({
    Key? key,
    required String label,
    IconData? icon,
    required VoidCallback onPressed,
  }) =>
      PosButton(
        key: key,
        label: label,
        backgroundColor: PosColors.btnCashGreen,
        icon: icon,
        onPressed: onPressed,
      );

  factory PosButton.blue({
    Key? key,
    required String label,
    IconData? icon,
    required VoidCallback onPressed,
  }) =>
      PosButton(
        key: key,
        label: label,
        backgroundColor: PosColors.btnCardBlue,
        icon: icon,
        onPressed: onPressed,
      );

  factory PosButton.teal({
    Key? key,
    required String label,
    IconData? icon,
    required VoidCallback onPressed,
  }) =>
      PosButton(
        key: key,
        label: label,
        backgroundColor: PosColors.btnPrintTeal,
        icon: icon,
        onPressed: onPressed,
      );

  factory PosButton.orange({
    Key? key,
    required String label,
    IconData? icon,
    required VoidCallback onPressed,
  }) =>
      PosButton(
        key: key,
        label: label,
        backgroundColor: PosColors.btnVoidOrange,
        icon: icon,
        onPressed: onPressed,
      );

  factory PosButton.red({
    Key? key,
    required String label,
    IconData? icon,
    required VoidCallback onPressed,
  }) =>
      PosButton(
        key: key,
        label: label,
        backgroundColor: PosColors.btnCancelRed,
        icon: icon,
        onPressed: onPressed,
      );

  factory PosButton.grey({
    Key? key,
    required String label,
    IconData? icon,
    required VoidCallback onPressed,
  }) =>
      PosButton(
        key: key,
        label: label,
        backgroundColor: PosColors.btnNewTxnGrey,
        icon: icon,
        onPressed: onPressed,
      );

  factory PosButton.outlined({
    Key? key,
    required String label,
    required VoidCallback onPressed,
  }) =>
      PosButton(
        key: key,
        label: label,
        backgroundColor: PosColors.primary,
        onPressed: onPressed,
        outlined: true,
      );

  @override
  Widget build(BuildContext context) {
    if (outlined) {
      return SizedBox(
        height: PosDimens.buttonHeight,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: backgroundColor,
            side: BorderSide(color: backgroundColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(label, style: const TextStyle(fontSize: PosDimens.buttonText)),
        ),
      );
    }

    return SizedBox(
      height: PosDimens.buttonHeight,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: icon != null ? Icon(icon, size: 20) : const SizedBox.shrink(),
        label: Text(label, style: const TextStyle(fontSize: PosDimens.buttonText)),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: PosColors.textOnPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
