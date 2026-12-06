import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class ContactsSearchBar extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;
  final String? initialValue;
  final TextEditingController? controller;

  const ContactsSearchBar({
    super.key,
    required this.onChanged,
    this.onClear,
    this.initialValue,
    this.controller,
  });

  @override
  State<ContactsSearchBar> createState() => _ContactsSearchBarState();
}

class _ContactsSearchBarState extends State<ContactsSearchBar> {
  TextEditingController? _internalController;
  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController!;
  late final ValueNotifier<bool> _hasTextNotifier;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TextEditingController(
        text: widget.initialValue ?? '',
      );
    }
    _hasTextNotifier =
        ValueNotifier<bool>(_effectiveController.text.isNotEmpty);
    _effectiveController.addListener(_syncHasText);
  }

  void _syncHasText() {
    final bool hasText = _effectiveController.text.isNotEmpty;
    if (_hasTextNotifier.value != hasText) {
      _hasTextNotifier.value = hasText;
    }
  }

  @override
  void didUpdateWidget(covariant ContactsSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _internalController)
          ?.removeListener(_syncHasText);
      if (widget.controller == null && _internalController == null) {
        _internalController = TextEditingController(
          text: widget.initialValue ?? '',
        );
      }
      _effectiveController.addListener(_syncHasText);
      _syncHasText();
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_syncHasText);
    _hasTextNotifier.dispose();
    _internalController?.dispose();
    super.dispose();
  }

  void _onTextChange(String value) {
    widget.onChanged(value.trim());
  }

  void _clear() {
    _effectiveController.clear();
    widget.onChanged('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.h,
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.border, width: 1.2),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x081C1816),
            offset: Offset(0, 2),
            blurRadius: 8,
          ),
        ],
      ),
      child: ValueListenableBuilder<bool>(
        valueListenable: _hasTextNotifier,
        builder: (BuildContext context, bool hasText, _) {
          return TextField(
            controller: _effectiveController,
            onChanged: _onTextChange,
            style: getMediumStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s14,
            ),
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: ColorManager.surface,
              hintText: AppStrings.searchContactsHint,
              hintStyle: getRegularStyle(
                color: ColorManager.textTertiary,
                fontSize: FontSize.s14,
              ),
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                child: SvgPicture.asset(
                  IconAssets.search,
                  width: 20.r,
                  height: 20.r,
                  colorFilter: const ColorFilter.mode(
                    ColorManager.textTertiary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              prefixIconConstraints: BoxConstraints(minWidth: 44.w),
              suffixIcon: hasText
                  ? IconButton(
                      icon: Icon(
                        Icons.close_rounded,
                        color: ColorManager.textTertiary,
                        size: 18.r,
                      ),
                      onPressed: _clear,
                    )
                  : null,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 14.h,
              ),
            ),
          );
        },
      ),
    );
  }
}
