import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/app_constant/app_colors.dart';

const Color headerColor = Color(0xFF344054);

class CustomTextFormField extends StatelessWidget {
  final String? headerText;
  final bool readOnly;
  final bool isRequired;
  final bool reduceSpacing;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final Function()? onTap;
  final int maxLine;
  final Color hintColor;
  final bool obscureText;
  final double horizntalPadding;
  final double verticalPadding;
  final double height;
  final Widget? sufix;
  final String? hintText;
  final String? labelText;
  final Color filledColor;
  final String? errorText;
  final Widget? suffixIcon;
  final Function()? suffixOnTap;
  final Widget? prefixIcon;
  final TextAlignVertical? textAlignVertical;
  final Color suffixIconColor;
  final Color headerTextColor;
  final List<TextInputFormatter>? inputFormatter;
  final FormFieldValidator<String>? validator;
  final TextStyle? headerStyle;
  final TextStyle? textStyle;
  final TextStyle? labelStyle; // Added labelStyle parameter
  final bool removeBorder;
  final EdgeInsetsGeometry margin;
  final double bottomPadding;

  const CustomTextFormField({
    super.key,
    this.horizntalPadding = 8.0,
    this.verticalPadding = 8.0,
    this.isRequired = false,
    this.reduceSpacing = false,
    this.textStyle,
    this.maxLine = 1,
    this.headerText,
    this.textAlignVertical,
    this.headerTextColor = headerColor,
    this.height = 50,
    this.controller,
    this.readOnly = false,
    this.focusNode,
    this.inputType,
    this.headerStyle,
    this.labelStyle, // Added labelStyle parameter
    this.bottomPadding = 10,
    this.inputAction,
    this.onChanged,
    this.onSubmitted,
    this.sufix,
    this.onTap,
    this.obscureText = false,
    this.hintText,
    this.labelText,
    this.errorText,
    this.suffixIcon,
    this.prefixIcon,
    this.suffixOnTap,
    this.suffixIconColor = Colors.black45,
    this.inputFormatter,
    this.validator,
    this.hintColor = Colors.black45,
    this.filledColor = Colors.black45,
    this.removeBorder = false,
    this.margin = const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        headerText == null
            ? const SizedBox()
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: headerText!,
                        style: headerStyle ??
                            Theme.of(context).textTheme.bodyLarge,
                      ),
                      if (isRequired)
                        TextSpan(
                          text: ' *',
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(fontSize: 20.0, color: Colors.red),
                        ),
                    ],
                  ),
                ),
              ),
        Container(
          alignment: Alignment.center,
          margin: margin,
          child: TextFormField(
            textAlignVertical: textAlignVertical ?? TextAlignVertical.center,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            textAlign: TextAlign.left,
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: AppColors.kDarkBlack, fontSize: 14),
            readOnly: readOnly,
            onTap: onTap,
            inputFormatters: inputFormatter,
            controller: controller,
            focusNode: focusNode,
            maxLines: maxLine,
            textInputAction: inputAction,
            keyboardType: inputType,
            onChanged: onChanged,
            onFieldSubmitted: onSubmitted,
            obscureText: obscureText,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              isDense: reduceSpacing,
              contentPadding: EdgeInsets.symmetric(
                vertical: verticalPadding,
                horizontal: horizntalPadding,
              ),
              hintText: hintText,
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(color: AppColors.kGrey),
              labelText: labelText,
              labelStyle: (errorText != null
                  ? Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: Colors.red)
                  : labelStyle ??
                      Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(color: AppColors.kGrey)),
              errorText: errorText,
              errorStyle: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(color: Colors.red, fontSize: 11.0),
              errorMaxLines: 3,
              suffixIcon: suffixIcon,
              suffix: sufix,
              prefixIcon: prefixIcon,
              enabledBorder: removeBorder
                  ? const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black12),
                    )
                  : OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.black12),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
              focusedBorder: removeBorder
                  ? const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    )
                  : OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.black12),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
              errorBorder: removeBorder
                  ? const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                    )
                  : OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.red),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
              focusedErrorBorder: removeBorder
                  ? const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                    )
                  : OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.red),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
            ),
            validator: validator,
          ),
        ),
        SizedBox(height: bottomPadding),
      ],
    );
  }
}
