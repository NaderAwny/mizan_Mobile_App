import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/contact_model.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_cubit.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_state.dart';
import 'package:mizan/presentation/customers/widgets/alphabet_section_header.dart';
import 'package:mizan/presentation/customers/widgets/contact_card.dart';
import 'package:mizan/presentation/customers/widgets/vip_contact_card.dart';
import 'package:mizan/presentation/customers/widgets/vip_stats_hero_card.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';

class CustomersListBody extends StatelessWidget {
  final ScrollController scrollController;
  final ContactsState state;
  final ValueChanged<String> onNavigateToProfile;
  final ValueChanged<Contact> onConfirmDelete;

  const CustomersListBody({
    super.key,
    required this.scrollController,
    required this.state,
    required this.onNavigateToProfile,
    required this.onConfirmDelete,
  });

  @override
  Widget build(BuildContext context) {
    final List<Contact> contacts = state.data ?? const <Contact>[];
    final bool isVipMode = state.isVipOnly;

    return RefreshIndicator(
      onRefresh: () => context.read<ContactsCubit>().getContacts(),
      color: ColorManager.primary,
      child: CustomScrollView(
        controller: scrollController,
        scrollCacheExtent: const ScrollCacheExtent.pixels(600),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: <Widget>[
          if (isVipMode)
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: VipStatsHeroCard(
                  totalVipCount: contacts.length,
                  totalPages: (contacts.length / 20).ceil() > 0
                      ? (contacts.length / 20).ceil()
                      : 1,
                ),
              ),
            ),
          if (contacts.isEmpty)
            _CustomersEmptySliver(isVipMode: isVipMode)
          else
            _CustomersSliverContent(
              contacts: contacts,
              flatRows: state.flatRows,
              isVipMode: isVipMode,
              onNavigateToProfile: onNavigateToProfile,
              onConfirmDelete: onConfirmDelete,
            ),
          if (state.isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                child: Center(
                  child: CircularProgressIndicator(color: ColorManager.primary),
                ),
              ),
            ),
          SliverToBoxAdapter(child: SizedBox(height: 80.h)),
        ],
      ),
    );
  }
}

class _CustomersEmptySliver extends StatelessWidget {
  final bool isVipMode;

  const _CustomersEmptySliver({required this.isVipMode});

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: 72.r,
                height: 72.r,
                decoration: const BoxDecoration(
                  color: ColorManager.surfaceVariant,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    isVipMode
                        ? Icons.star_border_rounded
                        : Icons.people_outline_rounded,
                    color: ColorManager.textTertiary,
                    size: 36.r,
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                isVipMode
                    ? 'لا يوجد عملاء مميزون مسجلون حالياً'
                    : AppStrings.noContactsYet,
                style: getBoldStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CustomersSliverContent extends StatelessWidget {
  final List<Contact> contacts;
  final List<Object> flatRows;
  final bool isVipMode;
  final ValueChanged<String> onNavigateToProfile;
  final ValueChanged<Contact> onConfirmDelete;

  const _CustomersSliverContent({
    required this.contacts,
    required this.flatRows,
    required this.isVipMode,
    required this.onNavigateToProfile,
    required this.onConfirmDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (isVipMode) {
      return SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        sliver: SliverList.builder(
          itemCount: contacts.length,
          itemBuilder: (BuildContext context, int index) {
            final Contact contact = contacts[index];
            return VipContactCard(
              key: ValueKey<String>(contact.id),
              contact: contact,
              onTap: () => onNavigateToProfile(contact.id),
              onCall: () {},
              onSendReminder: () {},
              onDelete: () => onConfirmDelete(contact),
            );
          },
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverList.builder(
        itemCount: flatRows.length,
        itemBuilder: (BuildContext context, int index) {
          final Object row = flatRows[index];
          if (row is String) {
            return AlphabetSectionHeader(
              key: ValueKey<String>('letter_$row'),
              letter: row,
            );
          }

          final Contact c = row as Contact;
          return ContactCard(
            key: ValueKey<String>(c.id),
            contact: c,
            onTap: () => onNavigateToProfile(c.id),
            onToggleVip: () {
              context.read<ContactsCubit>().toggleVip(c.id);
            },
            onDelete: () => onConfirmDelete(c),
          );
        },
      ),
    );
  }
}
