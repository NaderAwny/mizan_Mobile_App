// ─────────────────────────────────────────────────────────────
// CustomersView — Mizan design system & Figma Nodes #3:206 & #2025:647 compliant
// ─────────────────────────────────────────────────────────────

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/services/data_refresh_manager.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_cubit.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_state.dart';
import 'package:mizan/presentation/customers/widgets/contacts_search_bar.dart';
import 'package:mizan/presentation/customers/widgets/customers_list_body.dart';
import 'package:mizan/presentation/customers/widgets/delete_contact_bottom_sheet.dart';
import 'package:mizan/presentation/customers/widgets/vip_filter_tabs.dart';
import 'package:mizan/presentation/home/home_view.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class CustomersView extends StatelessWidget {
  const CustomersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ContactsCubit>(
      create: (_) => getIt<ContactsCubit>()..getContacts(),
      child: const _CustomersScreen(),
    );
  }
}

class _CustomersScreen extends StatefulWidget {
  const _CustomersScreen();

  @override
  State<_CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<_CustomersScreen> {
  final ScrollController _scrollController = ScrollController();
  late final TextEditingController _searchController;
  StreamSubscription<void>? _refreshSubscription;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController.addListener(_onScroll);
    // أي عملية لمست العملاء (مساعد/دفتر/إضافة يدوية) تحدّث القائمة
    // لحظياً بنفس البحث والفلتر الحاليين، من غير refresh يدوي.
    _refreshSubscription = getIt<DataRefreshManager>()
        .onChangedDebounced(DataDomain.contacts)
        .listen((_) {
      if (mounted) context.read<ContactsCubit>().getContacts();
    });
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      final double maxScroll = _scrollController.position.maxScrollExtent;
      final double currentScroll = _scrollController.position.pixels;
      if (currentScroll >= (maxScroll * 0.8)) {
        context.read<ContactsCubit>().loadMoreContacts();
      }
    }
  }

  @override
  void dispose() {
    _refreshSubscription?.cancel();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    _searchController.clear();
    final bool isVipOnly = index == 1;
    context.read<ContactsCubit>().getContacts(search: '', isVipOnly: isVipOnly);
  }

  void _handleBack() {
    // If search is active, clear search and show all contacts first
    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
      context.read<ContactsCubit>().getContacts(search: '');
      return;
    }
    // If on VIP tab, return to 'All' contacts tab
    if (context.read<ContactsCubit>().state.isVipOnly) {
      _onTabChanged(0);
      return;
    }
    // If pushed as a separate route, pop it
    if (context.canPop()) {
      context.pop();
      return;
    }
    // If embedded in HomeView, switch back to Home dashboard (tab 0)
    const SwitchHomeTabNotification(0).dispatch(context);
  }

  void _confirmDelete(BuildContext context, Contact contact) {
    DeleteContactBottomSheet.show(
      context,
      contactName: contact.name,
      onConfirmDelete: () {
        context.read<ContactsCubit>().deleteContact(contact.id);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ContactsCubit, ContactsState>(
      listenWhen: (ContactsState prev, ContactsState curr) =>
          prev.flowState != curr.flowState,
      listener: (BuildContext context, ContactsState state) {
        FlowDialog.handle(context, state.flowState);
      },
      child: Scaffold(
        backgroundColor: ColorManager.background,
        appBar: AppBar(
          backgroundColor: ColorManager.surface,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          leading: Padding(
            padding: EdgeInsets.all(AppPadding.p8.r),
            child: Container(
              decoration: BoxDecoration(
                color: ColorManager.surfaceVariant,
                shape: BoxShape.circle,
                border: Border.all(
                  color: ColorManager.border,
                  width: AppSize.s1,
                ),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: ColorManager.textPrimary,
                  size: AppSize.s16.r,
                ),
                onPressed: _handleBack,
              ),
            ),
          ),
          title: BlocSelector<ContactsCubit, ContactsState, bool>(
            selector: (ContactsState s) => s.isVipOnly,
            builder: (BuildContext context, bool isVipOnly) {
              return Column(
                children: <Widget>[
                  Text(
                    isVipOnly
                        ? AppStrings.vipContacts
                        : AppStrings.contactsDirectory,
                    style: getBoldStyle(
                      color: ColorManager.textPrimary,
                      fontSize: FontSize.s16,
                    ),
                  ),
                  SizedBox(height: AppSize.s2.h),
                  Text(
                    isVipOnly
                        ? AppStrings.vipSubtitle
                        : AppStrings.contactsSubtitle,
                    style: getRegularStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s11,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        body: Column(
          children: <Widget>[
            // Pinned Search and Filter Bar (Never disappears on state changes)
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppPadding.p16.w,
                AppPadding.p12.h,
                AppPadding.p16.w,
                AppPadding.p8.h,
              ),
              child: Column(
                children: <Widget>[
                  ContactsSearchBar(
                    controller: _searchController,
                    onChanged: (String query) {
                      context.read<ContactsCubit>().searchContacts(query);
                    },
                    onClear: () {
                      context.read<ContactsCubit>().getContacts(search: '');
                    },
                  ),
                  SizedBox(height: AppSize.s8.h),
                  BlocSelector<ContactsCubit, ContactsState, bool>(
                    selector: (ContactsState s) => s.isVipOnly,
                    builder: (BuildContext context, bool isVipOnly) {
                      return VipFilterTabs(
                        tabs: const <String>[
                          AppStrings.allContacts,
                          AppStrings.vipContacts,
                        ],
                        selectedIndex: isVipOnly ? 1 : 0,
                        onTabSelected: _onTabChanged,
                      );
                    },
                  ),
                ],
              ),
            ),

            // Dynamic Contacts List with Loading / Error / Content states
            Expanded(
              child: BlocBuilder<ContactsCubit, ContactsState>(
                buildWhen: (ContactsState prev, ContactsState curr) =>
                    prev.flowState != curr.flowState ||
                    prev.data != curr.data ||
                    prev.flatRows != curr.flatRows ||
                    prev.isLoadingMore != curr.isLoadingMore ||
                    prev.isVipOnly != curr.isVipOnly,
                builder: (BuildContext context, ContactsState state) {
                  final Widget content = CustomersListBody(
                    scrollController: _scrollController,
                    state: state,
                    onNavigateToProfile: (String contactId) =>
                        _navigateToProfile(context, contactId),
                    onConfirmDelete: (Contact contact) =>
                        _confirmDelete(context, contact),
                  );
                  return state.flowState?.renderFullScreen(
                        context,
                        content: content,
                        onRetry: () =>
                            context.read<ContactsCubit>().getContacts(),
                      ) ??
                      content;
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          heroTag: 'customers_fab',
          backgroundColor: ColorManager.primary,
          elevation: AppElevation.e4,
          shape: const CircleBorder(),
          onPressed: () async {
            await context.push(Routes.contactFormRoute);
            if (context.mounted) {
              _searchController.clear();
              context.read<ContactsCubit>().getContacts(search: '');
            }
          },
          child: const Icon(
            Icons.add_rounded,
            color: ColorManager.white,
            size: AppSize.s28,
          ),
        ),
      ),
    );
  }

  Future<void> _navigateToProfile(
    BuildContext context,
    String contactId,
  ) async {
    await context.push(Routes.contactProfileRoute, extra: contactId);
    if (context.mounted) {
      _searchController.clear();
      context.read<ContactsCubit>().getContacts(search: '');
    }
  }
}
