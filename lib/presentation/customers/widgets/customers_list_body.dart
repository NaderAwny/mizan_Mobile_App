import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_cubit.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_state.dart';
import 'package:mizan/presentation/customers/widgets/vip_stats_hero_card.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/customers/widgets/customers_empty_sliver.dart';
import 'package:mizan/presentation/customers/widgets/customers_sliver_content.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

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
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p16.w,
                  vertical: AppPadding.p8.h,
                ),
                child: VipStatsHeroCard(
                  totalVipCount: contacts.length,
                  totalPages: (contacts.length / 20).ceil() > 0
                      ? (contacts.length / 20).ceil()
                      : 1,
                ),
              ),
            ),
          if (contacts.isEmpty)
            CustomersEmptySliver(isVipMode: isVipMode)
          else
            CustomersSliverContent(
              contacts: contacts,
              flatRows: state.flatRows,
              isVipMode: isVipMode,
              onNavigateToProfile: onNavigateToProfile,
              onConfirmDelete: onConfirmDelete,
            ),
          if (state.isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: AppPadding.p20),
                child: Center(
                  child: CircularProgressIndicator(color: ColorManager.primary),
                ),
              ),
            ),
          SliverToBoxAdapter(child: SizedBox(height: AppSize.s80.h)),
        ],
      ),
    );
  }
}
