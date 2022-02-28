import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trique/core/bases/widgets/atoms/height_size.dart';

import '../../../theme/base_colors.dart';
import '../../../theme/font_theme.dart';

class InputField extends StatelessWidget {
  const InputField({
    Key? key,
    this.maxLengthEnforcement,
    this.maxLength,
    this.label,
    this.style,
    this.hintText,
    this.controller,
    this.minLines,
    this.maxLines = 1,
    this.expands = false,
    this.errorText,
    this.onChanged,
    this.keyboardType,
    this.inputFormatters,
    this.onEditingComplete,
    this.isMandatory = false,
    this.validator,
    this.decoration,
    this.autovalidateMode,
    this.obscureText = false,
  }) : super(key: key);

  final String? label;
  final String? hintText;

  /// Controls the text being edited.
  ///
  /// If null, this widget will create its own [TextEditingController].
  final TextEditingController? controller;

  /// {@macro flutter.widgets.editableText.maxLines}
  ///  * [expands], which determines whether the field should fill the height of
  ///    its parent.
  final int? maxLines;

  /// {@macro flutter.widgets.editableText.minLines}
  ///  * [expands], which determines whether the field should fill the height of
  ///    its parent.
  final int? minLines;

  /// {@macro flutter.widgets.editableText.expands}
  final bool expands;

  final String? errorText;

  /// {@macro flutter.widgets.editableText.onChanged}
  ///
  /// See also:
  ///
  ///  * [inputFormatters], which are called before [onChanged]
  ///    runs and can validate and change ("format") the input value.
  ///  * [onEditingComplete], [onSubmitted]:
  ///    which are more specialized input change notifications.
  final ValueChanged<String>? onChanged;

  /// {@macro flutter.widgets.editableText.onEditingComplete}
  final VoidCallback? onEditingComplete;

  /// {@macro flutter.widgets.editableText.inputFormatters}
  final List<TextInputFormatter>? inputFormatters;

  /// {@macro flutter.widgets.editableText.keyboardType}
  final TextInputType? keyboardType;

  /// The maximum number of characters (Unicode scalar values) to allow in the
  /// text field.
  ///
  /// If set, a character counter will be displayed below the
  /// field showing how many characters have been entered. If set to a number
  /// greater than 0, it will also display the maximum number allowed. If set
  /// to [TextField.noMaxLength] then only the current character
  /// count is displayed.
  ///
  /// After [maxLength] characters have been input, additional input
  /// is ignored, unless [maxLengthEnforcement] is set to
  /// [MaxLengthEnforcement.none].
  ///
  /// The text field enforces the length with a
  /// [LengthLimitingTextInputFormatter],
  /// which is evaluated after the supplied [inputFormatters], if any.
  ///
  /// This value must be either null, [TextField.noMaxLength],
  /// or greater than 0.
  /// If null (the default) then there is no limit to the number of characters
  /// that can be entered. If set to [TextField.noMaxLength], then no limit will
  /// be enforced, but the number of characters entered will still be displayed.
  ///
  /// Whitespace characters (e.g. newline, space, tab) are included in the
  /// character count.
  ///
  /// {@macro flutter.services.lengthLimitingTextInputFormatter.maxLength}
  final int? maxLength;

  /// Determines how the [maxLength] limit should be enforced.
  ///
  /// {@macro flutter.services.textFormatter.effectiveMaxLengthEnforcement}
  ///
  /// {@macro flutter.services.textFormatter.maxLengthEnforcement}
  final MaxLengthEnforcement? maxLengthEnforcement;

  /// The style to use for the text being edited.
  ///
  /// If null, defaults to the `subtitle1` text style from the current [Theme].
  final TextStyle? style;

  final bool isMandatory;

  /// Alternating between error and normal state can cause the height of the
  /// [TextFormField] to change if no other subtext decoration is set on the
  /// field. To create a field whose height is fixed regardless of whether or
  /// not an error is displayed, either wrap the  [TextFormField] in a fixed
  /// height parent like [SizedBox], or set the [InputDecoration.helperText]
  /// parameter to a space.
  final FormFieldValidator<String>? validator;

  final InputDecoration? decoration;

  final AutovalidateMode? autovalidateMode;

  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          if (isMandatory)
            RichText(
              text: TextSpan(
                children: <InlineSpan>[
                  TextSpan(
                    text: '$label ',
                    style: FontTheme.rubik14w500black1(),
                  ),
                  TextSpan(
                    text: '*',
                    style: FontTheme.rubik14w500black1().copyWith(
                      color: BaseColors.danger,
                    ),
                  ),
                ],
              ),
            )
          else
            Text(
              label!,
              style: FontTheme.rubik14w500black1(),
            ),
          const HeightSize(4),
        ],
        TextFormField(
          controller: controller,
          minLines: minLines,
          maxLines: maxLines,
          style: style ?? FontTheme.rubik14w500black1(),
          onChanged: onChanged,
          onEditingComplete: onEditingComplete,
          inputFormatters: inputFormatters,
          keyboardType: keyboardType,
          maxLength: maxLength,
          maxLengthEnforcement: maxLengthEnforcement,
          validator: validator,
          autovalidateMode: autovalidateMode,
          obscureText: obscureText,
          decoration: (decoration ??
                  InputDecoration(
                    hintStyle: FontTheme.rubik14w400black4(),
                    counter: const Offstage(),
                    border: const OutlineInputBorder(),
                  ))
              .copyWith(
            hintText: hintText,
            errorText: errorText,
            errorMaxLines: 2,
          ),
        )
      ],
    );
  }
}
