import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:trique/core/theme/base_colors.dart';
import 'package:trique/core/theme/font_theme.dart';

enum ButtonType {
  filled,
  outlined,
}

/// A Primary Button.
class Button extends StatelessWidget {
  /// Creates A Primary Button.
  ///
  /// the either both of [text] and [child] cannot be null or null.
  const Button({
    Key? key,
    this.child,
    this.text,
    this.onPressed,
    this.borderRadius,
    this.width,
    this.height,
    this.isLoading = false,
    this.hasBorder = false,
    this.activeColor,
    this.buttonType = ButtonType.filled,
    this.padding,
    this.textStyle,
  })  : assert(text == null || child == null, 'One of them must be null.'),
        assert(child != null || text != null, 'One of them must not be null.'),
        super(key: key);

  final ButtonType buttonType;

  /// If null describe this button is disabled.
  ///
  /// Defaults to null.
  final VoidCallback? onPressed;

  /// Either [child] or [text] must not be null.
  ///
  /// Specify child for dynamic content.
  final Widget? child;

  /// Whether button has text content.
  final String? text;

  final TextStyle? textStyle;

  /// If non-null, the corners of this box are rounded by this [BorderRadius].
  ///
  /// Applies only to boxes with rectangular shapes; ignored if shape is not
  /// [BoxShape.rectangle].
  ///
  /// {@macro flutter.painting.BoxDecoration.clip}
  final BorderRadius? borderRadius;

  /// if non-null, this box button will use specific width.
  final double? width;

  /// if non-null, this box button will use specific width.
  final double? height;

  /// Whether button in loading state
  final bool isLoading;

  /// Active Color
  final Color? activeColor;

  /// Whether button in loading state
  final bool hasBorder;

  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final primary = Theme.of(context).primaryColor;
    if (buttonType == ButtonType.outlined) {
      return Container(
        width: width,
        height: height ?? 42,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: borderRadius ?? BorderRadius.circular(8),
          border: Border.all(
            color: enabled
                ? hasBorder
                    ? BaseColors.border
                    : (activeColor ?? BaseColors.primary)
                : BaseColors.disableColor,
            width: 2,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              child: Padding(
                padding: padding ?? EdgeInsets.zero,
                child: child ??
                    Center(
                      child: isLoading
                          ? const SpinKitRing(
                              color: Colors.white,
                              size: 24,
                              lineWidth: 4,
                            )
                          : Text(
                              text.toString(),
                              style: FontTheme.rubik14w500black1().copyWith(
                                color: activeColor ?? primary,
                              ),
                            ),
                    ),
              ),
            ),
          ),
        ),
      );
    }
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: enabled
            ? activeColor ?? BaseColors.primary
            : BaseColors.disableColor,
        borderRadius: borderRadius ?? BorderRadius.circular(8),
      ),
      height: height ?? 42,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            child: Padding(
              padding: padding ?? EdgeInsets.zero,
              child: Center(
                child: isLoading
                    ? const SpinKitRing(
                        color: Colors.white,
                        size: 24,
                        lineWidth: 4,
                      )
                    : Text(
                        text.toString(),
                        style: textStyle ?? FontTheme.rubik14w500black1(),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
