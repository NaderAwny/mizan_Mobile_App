import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_cubit.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_state.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/operations/widgets/contact_tile.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

class ContactPickerResult {
  final String? contactId;
  final String name;
  final bool isVip;

  const ContactPickerResult({
    this.contactId,
    required this.name,
    this.isVip = false,
  });

  bool get isFromDirectory => contactId != null && contactId!.isNotEmpty;
}

class ContactPickerBottomSheet extends StatefulWidget {
  final String? selectedContactId;
  final String? selectedName;

  const ContactPickerBottomSheet({
    super.key,
    this.selectedContactId,
    this.selectedName,
  });

  static Future<ContactPickerResult?> show(
    BuildContext context, {
    String? selectedContactId,
    String? selectedName,
  }) {
    return showModalBottomSheet<ContactPickerResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ColorManager.transparent,
      builder: (_) => ContactPickerBottomSheet(
        selectedContactId: selectedContactId,
        selectedName: selectedName,
      ),
    );
  }

  @override
  State<ContactPickerBottomSheet> createState() =>
      _ContactPickerBottomSheetState();
}

class _ContactPickerBottomSheetState extends State<ContactPickerBottomSheet> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _manualNameController = TextEditingController();
  final ValueNotifier<bool> _isManualEntryOpenNotifier = ValueNotifier<bool>(
    false,
  );
  final ValueNotifier<bool> _hasSearchTextNotifier = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_syncSearchText);
  }

  void _syncSearchText() {
    final bool hasText = _searchController.text.isNotEmpty;
    if (_hasSearchTextNotifier.value != hasText) {
      _hasSearchTextNotifier.value = hasText;
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_syncSearchText);
    _isManualEntryOpenNotifier.dispose();
    _hasSearchTextNotifier.dispose();
    _searchController.dispose();
    _manualNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ContactsCubit>(
      create: (_) => getIt<ContactsCubit>()..getContacts(),
      child: Builder(
        builder: (BuildContext context) {
          return Container(
            height: MediaQuery.of(context).size.height * 0.85,
            decoration: BoxDecoration(
              color: ColorManager.background,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppRadius.r24.r),
                topRight: Radius.circular(AppRadius.r24.r),
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: ColorManager.black.withAlpha(20),
                  blurRadius: AppSize.s20,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              children: <Widget>[
                // Top drag handle
                Container(
                  margin: EdgeInsets.symmetric(vertical: AppMargin.m10.h),
                  width: AppSize.s44.w,
                  height: AppSize.s4.h,
                  decoration: BoxDecoration(
                    color: ColorManager.borderDark,
                    borderRadius: BorderRadius.circular(AppRadius.r10.r),
                  ),
                ),

                // Header
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p20.w,
                    vertical: AppPadding.p8.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            AppStrings.contactPickerBottomSheetText1,
                            style: getBoldStyle(
                              color: ColorManager.textPrimary,
                              fontSize: FontSize.s17,
                            ),
                          ),
                          SizedBox(height: AppSize.s2.h),
                          Text(
                            AppStrings.contactPickerBottomSheetText2,
                            style: getRegularStyle(
                              color: ColorManager.textSecondary,
                              fontSize: FontSize.s10.sp,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        style: IconButton.styleFrom(
                          backgroundColor: ColorManager.surfaceVariant,
                          shape: const CircleBorder(),
                        ),
                        icon: Icon(
                          Icons.close_rounded,
                          color: ColorManager.textPrimary,
                          size: AppSize.s18.r,
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(color: ColorManager.border, height: AppSize.s1),

                // Manual Name Card / Toggle
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppPadding.p16.w,
                    AppPadding.p12.h,
                    AppPadding.p16.w,
                    AppPadding.p4.h,
                  ),
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _isManualEntryOpenNotifier,
                    builder: (BuildContext context, bool isManualEntryOpen, _) {
                      return Container(
                        padding: EdgeInsets.all(AppPadding.p12.r),
                        decoration: BoxDecoration(
                          color: ColorManager.surface,
                          borderRadius: BorderRadius.circular(AppRadius.r14.r),
                          border: Border.all(
                            color: isManualEntryOpen
                                ? ColorManager.primary
                                : ColorManager.border,
                            width: isManualEntryOpen ? 1.5 : 1.0,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            InkWell(
                              onTap: () {
                                _isManualEntryOpenNotifier.value =
                                    !isManualEntryOpen;
                              },
                              child: Row(
                                children: <Widget>[
                                  Container(
                                    padding: EdgeInsets.all(AppPadding.p8.r),
                                    decoration: BoxDecoration(
                                      color: ColorManager.lightPrimary,
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.r10.r,
                                      ),
                                    ),
                                    child: SvgPicture.asset(
                                      IconAssets.user,
                                      width: AppSize.s16.r,
                                      height: AppSize.s16.r,
                                      colorFilter: const ColorFilter.mode(
                                        ColorManager.primary,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: AppSize.s10.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          AppStrings
                                              .contactPickerBottomSheetText3,
                                          style: getBoldStyle(
                                            color: ColorManager.textPrimary,
                                            fontSize: FontSize.s13,
                                          ),
                                        ),
                                        Text(
                                          AppStrings
                                              .contactPickerBottomSheetText4,
                                          style: getRegularStyle(
                                            color: ColorManager.textSecondary,
                                            fontSize: FontSize.s11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    isManualEntryOpen
                                        ? Icons.keyboard_arrow_up_rounded
                                        : Icons.keyboard_arrow_down_rounded,
                                    color: ColorManager.textSecondary,
                                    size: AppSize.s20.r,
                                  ),
                                ],
                              ),
                            ),
                            if (isManualEntryOpen) ...<Widget>[
                              SizedBox(height: AppSize.s10.h),
                              Row(
                                children: <Widget>[
                                  Expanded(
                                    child: TextField(
                                      controller: _manualNameController,
                                      decoration: InputDecoration(
                                        hintText: AppStrings
                                            .contactPickerBottomSheetText5,
                                        hintStyle: getRegularStyle(
                                          color: ColorManager.textTertiary,
                                          fontSize: FontSize.s13,
                                        ),
                                        filled: true,
                                        fillColor: ColorManager.surfaceVariant,
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: AppPadding.p12.w,
                                          vertical: AppPadding.p10.h,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            AppRadius.r10.r,
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: AppSize.s8.w),
                                  ElevatedButton(
                                    onPressed: () {
                                      final String name = _manualNameController
                                          .text
                                          .trim();
                                      if (name.isNotEmpty) {
                                        Navigator.pop(
                                          context,
                                          ContactPickerResult(name: name),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: ColorManager.primary,
                                      foregroundColor: ColorManager.white,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: AppPadding.p16.w,
                                        vertical: AppPadding.p12.h,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.r10.r,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      AppStrings.contactPickerBottomSheetText6,
                                      style: getBoldStyle(
                                        color: ColorManager.white,
                                        fontSize: FontSize.s12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // Search & Filter Header
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p16.w,
                    vertical: AppPadding.p8.h,
                  ),
                  child: Row(
                    children: <Widget>[
                      // Search Field
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: ColorManager.surface,
                            borderRadius: BorderRadius.circular(
                              AppRadius.r12.r,
                            ),
                            border: Border.all(color: ColorManager.border),
                          ),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: _hasSearchTextNotifier,
                            builder: (BuildContext context, bool hasText, _) {
                              return TextField(
                                style: getRegularStyle(
                                  color: ColorManager.black,
                                  fontSize: FontSize.s13,
                                ),
                                controller: _searchController,
                                onChanged: (String val) {
                                  context.read<ContactsCubit>().searchContacts(
                                    val,
                                  );
                                },
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: ColorManager.surface,
                                  hintText:
                                      AppStrings.contactPickerBottomSheetText7,
                                  hintStyle: getRegularStyle(
                                    color: ColorManager.textTertiary,
                                    fontSize: FontSize.s13,
                                  ),
                                  prefixIcon: Padding(
                                    padding: EdgeInsets.all(AppPadding.p12.r),
                                    child: SvgPicture.asset(
                                      IconAssets.search,
                                      width: AppSize.s16.r,
                                      height: AppSize.s16.r,
                                      colorFilter: const ColorFilter.mode(
                                        ColorManager.textSecondary,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                  suffixIcon: hasText
                                      ? IconButton(
                                          icon: Icon(
                                            Icons.clear_rounded,
                                            size: AppSize.s16.r,
                                            color: ColorManager.textSecondary,
                                          ),
                                          onPressed: () {
                                            _searchController.clear();
                                            context
                                                .read<ContactsCubit>()
                                                .searchContacts("");
                                          },
                                        )
                                      : null,
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: AppPadding.p12.w,
                                    vertical: AppPadding.p12.h,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: AppSize.s8.w),
                      // VIP Filter toggle
                      BlocSelector<ContactsCubit, ContactsState, bool>(
                        selector: (ContactsState state) => state.isVipOnly,
                        builder: (BuildContext ctx, bool isVip) {
                          return GestureDetector(
                            onTap: () {
                              context.read<ContactsCubit>().setVipFilter(
                                !isVip,
                              );
                            },
                            child: AnimatedContainer(
                              duration: AppDuration.d200,
                              padding: EdgeInsets.symmetric(
                                horizontal: AppPadding.p10.w,
                                vertical: AppPadding.p10.h,
                              ),
                              decoration: BoxDecoration(
                                color: isVip
                                    ? ColorManager.lightSecondary
                                    : ColorManager.surface,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r12.r,
                                ),
                                border: Border.all(
                                  color: isVip
                                      ? ColorManager.secondary
                                      : ColorManager.border,
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  SvgPicture.asset(
                                    IconAssets.star,
                                    width: AppSize.s14.r,
                                    height: AppSize.s14.r,
                                    colorFilter: ColorFilter.mode(
                                      isVip
                                          ? ColorManager.secondary
                                          : ColorManager.textSecondary,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: AppSize.s4.w),
                                  Text(
                                    "VIP",
                                    style: getBoldStyle(
                                      color: isVip
                                          ? ColorManager.darkSecondary
                                          : ColorManager.textSecondary,
                                      fontSize: FontSize.s11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                // Contacts List
                Expanded(
                  child: BlocBuilder<ContactsCubit, ContactsState>(
                    buildWhen: (ContactsState prev, ContactsState curr) =>
                        prev.flowState != curr.flowState ||
                        prev.data != curr.data,
                    builder: (BuildContext ctx, ContactsState state) {
                      if (state.flowState is LoadingState &&
                          (state.data == null || state.data!.isEmpty)) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: ColorManager.primary,
                          ),
                        );
                      }

                      final List<Contact> contacts = state.data ?? <Contact>[];

                      if (contacts.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.all(AppPadding.p24.r),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                SvgPicture.asset(
                                  IconAssets.users,
                                  width: AppSize.s42.r,
                                  height: AppSize.s42.r,
                                  colorFilter: const ColorFilter.mode(
                                    ColorManager.textTertiary,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                SizedBox(height: AppSize.s12.h),
                                Text(
                                  AppStrings.contactPickerBottomSheetText8,
                                  style: getBoldStyle(
                                    color: ColorManager.textPrimary,
                                    fontSize: FontSize.s14,
                                  ),
                                ),
                                SizedBox(height: AppSize.s4.h),
                                Text(
                                  AppStrings.contactPickerBottomSheetText9,
                                  style: getRegularStyle(
                                    color: ColorManager.textSecondary,
                                    fontSize: FontSize.s12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      return ListView.separated(
                        scrollCacheExtent: const ScrollCacheExtent.pixels(600),
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.symmetric(
                          horizontal: AppPadding.p16.w,
                          vertical: AppPadding.p8.h,
                        ),
                        itemCount: contacts.length,
                        separatorBuilder: (BuildContext context, int index) =>
                            SizedBox(height: AppSize.s6.h),
                        itemBuilder: (BuildContext ctx, int index) {
                          final Contact contact = contacts[index];
                          final bool isSelected =
                              widget.selectedContactId == contact.id;

                          return ContactTile(
                            key: ValueKey<String>(contact.id),
                            contact: contact,
                            isSelected: isSelected,
                            onTap: () {
                              Navigator.pop(
                                context,
                                ContactPickerResult(
                                  contactId: contact.id,
                                  name: contact.name,
                                  isVip: contact.isVip,
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
