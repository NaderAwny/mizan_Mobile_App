// ─────────────────────────────────────────────────────────────────────────────
// GetVoiceNoteView — Mizan Voice Notes List (Figma Node #3:1535)
// Responsive, high-performance voice note feed with audio preview and filters
// ─────────────────────────────────────────────────────────────────────────────

import 'dart:async';
import 'dart:math' as math;
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/utils/date_utils.dart';
import 'package:mizan/app/services/voice_note_audio_service.dart';
import 'package:mizan/data/request/voice_note_request/voice_note_request.dart';
import 'package:mizan/domain/model/voice_note_model/voice_note_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/voice_note/create_voice_note_cubit/create_voice_note_view.dart';
import 'package:mizan/presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_view.dart';
import 'package:mizan/presentation/voice_note/get_voice_note_cubit/get_voice_note_cubit.dart';
import 'package:mizan/presentation/voice_note/get_voice_note_cubit/get_voice_note_state.dart';
import 'package:mizan/presentation/voice_note/voice_notes_summary_cubit/voice_notes_summary_cubit.dart';
import 'package:mizan/presentation/voice_note/voice_notes_summary_cubit/voice_notes_summary_state.dart';
import 'package:mizan/presentation/voice_note/widgets/voice_notes_period_tabs.dart';
import 'package:mizan/presentation/voice_note/widgets/voice_notes_summary_card.dart';

class GetVoiceNoteView extends StatelessWidget {
  const GetVoiceNoteView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<GetListVoiceNotesCubit>(
      create: (_) => getIt<GetListVoiceNotesCubit>()..getListVoiceNotes(),
      child: BlocProvider<VoiceNotesSummaryCubit>(
        create: (_) => getIt<VoiceNotesSummaryCubit>()..getSummary(),
        child: const _GetVoiceNoteScreen(),
      ),
    );
  }
}

class _GetVoiceNoteScreen extends StatefulWidget {
  const _GetVoiceNoteScreen();

  @override
  State<_GetVoiceNoteScreen> createState() => _GetVoiceNoteScreenState();
}

class _GetVoiceNoteScreenState extends State<_GetVoiceNoteScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  // Filter tab definitions
  static const List<String> _filterTabs = <String>[
    AppStrings.allTransactions,
    AppStrings.quickSale,
    AppStrings.quickPurchase,
    AppStrings.createVoiceNoteViewText7,
    AppStrings.createVoiceNoteViewText8,
  ];

  static const List<String?> _filterTypeValues = <String?>[
    null,
    VoiceNoteOperationType.sale,
    VoiceNoteOperationType.purchase,
    VoiceNoteOperationType.installmentCollection,
    VoiceNoteOperationType.installmentPayment,
  ];

  Timer? _playbackTimer;
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    _audioPlayer.onDurationChanged.listen((Duration dur) {
      if (mounted) {
        context.read<GetListVoiceNotesCubit>().updatePlayback(
          currentAudioDuration: dur,
        );
      }
    });

    _audioPlayer.onPositionChanged.listen((Duration pos) {
      if (!mounted) return;
      final GetListVoiceNotesCubit cubit = context
          .read<GetListVoiceNotesCubit>();
      final int totalMs = cubit.state.currentAudioDuration.inMilliseconds;
      final double progress = totalMs > 0
          ? (pos.inMilliseconds / totalMs).clamp(0.0, 1.0)
          : 0.0;
      cubit.updatePlayback(currentPosition: pos, playbackProgress: progress);
    });

    _audioPlayer.onPlayerComplete.listen((_) {
      if (!mounted) return;
      context.read<GetListVoiceNotesCubit>().updatePlayback(
        clearPlayingId: true,
        playbackProgress: 0.0,
        currentAudioDuration: Duration.zero,
        currentPosition: Duration.zero,
      );
    });
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      final double maxScroll = _scrollController.position.maxScrollExtent;
      final double currentScroll = _scrollController.position.pixels;
      if (currentScroll >= (maxScroll * 0.8)) {
        context.read<GetListVoiceNotesCubit>().loadMoreVoiceNotes();
      }
    }
  }

  @override
  void dispose() {
    _playbackTimer?.cancel();
    _audioPlayer.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _toggleAudioPreview(VoiceNoteModel item) async {
    final GetListVoiceNotesCubit cubit = context.read<GetListVoiceNotesCubit>();
    if (cubit.state.currentlyPlayingId == item.id) {
      // إيقاف التشغيل
      await _audioPlayer.stop();
      cubit.updatePlayback(
        clearPlayingId: true,
        playbackProgress: 0.0,
        currentAudioDuration: Duration.zero,
        currentPosition: Duration.zero,
      );
    } else {
      // إيقاف أي تشغيل سابق
      await _audioPlayer.stop();
      cubit.updatePlayback(
        currentlyPlayingId: item.id,
        playbackProgress: 0.0,
        currentAudioDuration: Duration.zero,
        currentPosition: Duration.zero,
      );

      if (item.audioPath.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppStrings.getVoiceNoteByIdViewText1)),
          );
        }
        cubit.updatePlayback(clearPlayingId: true);
        return;
      }

      try {
        final Source source = await VoiceNoteAudioService.resolveSource(
          voiceNoteId: item.id,
          audioPath: item.audioPath,
          audioUrl: item.audioUrl,
        );
        await _audioPlayer.play(source);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppStrings.getVoiceNoteByIdViewText2)),
          );
          cubit.updatePlayback(clearPlayingId: true, playbackProgress: 0.0);
        }
      }
    }
  }

  List<VoiceNoteModel> _filterItems(
    List<VoiceNoteModel> allItems,
    int selectedFilterIndex,
    String searchQuery,
  ) {
    final String? selectedType = _filterTypeValues[selectedFilterIndex];
    return allItems.where((VoiceNoteModel item) {
      // Type match
      final bool matchesType =
          selectedType == null ||
          item.operationType.toLowerCase() == selectedType.toLowerCase();

      // Search match
      final String query = searchQuery.trim().toLowerCase();
      final bool matchesSearch =
          query.isEmpty ||
          item.contactName.toLowerCase().contains(query) ||
          item.notes.toLowerCase().contains(query) ||
          item.operationTypeLabel.toLowerCase().contains(query) ||
          item.amount.toString().contains(query);

      return matchesType && matchesSearch;
    }).toList();
  }

  Future<void> _navigateToCreate() async {
    final bool? result = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => const CreateVoiceNoteView()),
    );
    if (result == true && mounted) {
      context.read<GetListVoiceNotesCubit>().getListVoiceNotes();
      context.read<VoiceNotesSummaryCubit>().getSummary();
    }
  }

  void _navigateToDetails(String id) async {
    final bool? result = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => GetVoiceNoteByIdView(id: id)),
    );
    if (result == true && mounted) {
      context.read<GetListVoiceNotesCubit>().getListVoiceNotes();
      context.read<VoiceNotesSummaryCubit>().getSummary();
    }
  }

  Future<void> _onPeriodSelected(BuildContext context, String period) async {
    final summaryCubit = context.read<VoiceNotesSummaryCubit>();
    if (period != 'custom') {
      await summaryCubit.getSummary(period: period);
      return;
    }

    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 3),
      lastDate: now,
      helpText: AppStrings.voiceSummarySelectDateRange,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: ColorManager.primary,
              onPrimary: ColorManager.white,
              surface: ColorManager.surface,
              onSurface: ColorManager.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked == null || !mounted) return;
    final dateFmt = intl.DateFormat('yyyy-MM-dd', 'en_US');
    await summaryCubit.getSummary(
      period: 'custom',
      from: dateFmt.format(picked.start),
      to: dateFmt.format(picked.end),
    );
  }

  Widget _buildPeriodTabsBar() {
    return Container(
      width: double.infinity,
      color: ColorManager.surface,
      padding: EdgeInsets.only(top: AppPadding.p10.h, bottom: AppPadding.p10.h),
      child: BlocBuilder<VoiceNotesSummaryCubit, VoiceNotesSummaryState>(
        buildWhen: (VoiceNotesSummaryState p, VoiceNotesSummaryState c) =>
            p.selectedPeriod != c.selectedPeriod,
        builder: (BuildContext context, VoiceNotesSummaryState state) {
          return VoiceNotesPeriodTabs(
            selectedPeriod: state.selectedPeriod,
            onPeriodSelected: (period) => _onPeriodSelected(context, period),
          );
        },
      ),
    );
  }

  Widget _buildSummaryCardSliver() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.only(
          top: AppPadding.p12.h,
          bottom: AppPadding.p12.h,
        ),
        child: BlocBuilder<VoiceNotesSummaryCubit, VoiceNotesSummaryState>(
          buildWhen:
              (VoiceNotesSummaryState prev, VoiceNotesSummaryState curr) =>
                  prev.flowState != curr.flowState ||
                  prev.summary != curr.summary ||
                  prev.selectedPeriod != curr.selectedPeriod ||
                  prev.isBalanceVisible != curr.isBalanceVisible,
          builder: (BuildContext context, VoiceNotesSummaryState state) {
            final bool isLoading = state.flowState is LoadingState;
            final String? errorMessage = state.flowState is ErrorState
                ? (state.flowState as ErrorState).message
                : null;

            return VoiceNotesSummaryCard(
              summary: state.summary,
              selectedPeriod: state.selectedPeriod,
              isLoading: isLoading,
              errorMessage: errorMessage,
              isBalanceVisible: state.isBalanceVisible,
              onToggleVisibility: () => context
                  .read<VoiceNotesSummaryCubit>()
                  .toggleBalanceVisibility(),
              onRetry: () =>
                  context.read<VoiceNotesSummaryCubit>().getSummary(),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ColorManager.background,
        floatingActionButton: _buildFAB(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        body: SafeArea(
          child: Column(
            children: <Widget>[
              // ── Top Header ──────────────────────────────────────────────────
              _buildHeader(context),

              // ── Period Selector Tabs ────────────────────────────────────────
              _buildPeriodTabsBar(),

              // ── Scrollable Summary Card + Filters + Operations List ─────────
              Expanded(
                child: RefreshIndicator(
                  color: ColorManager.primary,
                  backgroundColor: ColorManager.surface,
                  onRefresh: () async {
                    await Future.wait([
                      context
                          .read<GetListVoiceNotesCubit>()
                          .getListVoiceNotes(),
                      context.read<VoiceNotesSummaryCubit>().getSummary(),
                    ]);
                  },
                  child:
                      BlocBuilder<
                        GetListVoiceNotesCubit,
                        GetListVoiceNotesState
                      >(
                        buildWhen:
                            (
                              GetListVoiceNotesState prev,
                              GetListVoiceNotesState curr,
                            ) =>
                                prev.flowState != curr.flowState ||
                                prev.data != curr.data ||
                                prev.selectedFilterIndex !=
                                    curr.selectedFilterIndex ||
                                prev.searchQuery != curr.searchQuery ||
                                prev.isLoadingMore != curr.isLoadingMore ||
                                prev.currentlyPlayingId !=
                                    curr.currentlyPlayingId ||
                                prev.playbackProgress !=
                                    curr.playbackProgress ||
                                prev.currentPosition != curr.currentPosition ||
                                prev.currentAudioDuration !=
                                    curr.currentAudioDuration,
                        builder:
                            (
                              BuildContext context,
                              GetListVoiceNotesState state,
                            ) {
                              final List<Widget> slivers = <Widget>[
                                _buildSummaryCardSliver(),
                                SliverToBoxAdapter(
                                  child: _buildSearchAndFilters(),
                                ),
                              ];

                              if (state.flowState is LoadingState &&
                                  (state.data == null || state.data!.isEmpty)) {
                                slivers.add(
                                  const SliverFillRemaining(
                                    hasScrollBody: false,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: ColorManager.primary,
                                      ),
                                    ),
                                  ),
                                );
                              } else if (state.flowState is ErrorState &&
                                  (state.data == null || state.data!.isEmpty)) {
                                final ErrorState error =
                                    state.flowState as ErrorState;
                                slivers.add(
                                  SliverFillRemaining(
                                    hasScrollBody: false,
                                    child: _buildErrorState(error.message),
                                  ),
                                );
                              } else {
                                final List<VoiceNoteModel> allItems =
                                    state.data ?? <VoiceNoteModel>[];
                                final List<VoiceNoteModel> filteredItems =
                                    _filterItems(
                                      allItems,
                                      state.selectedFilterIndex,
                                      state.searchQuery,
                                    );

                                if (filteredItems.isEmpty) {
                                  slivers.add(
                                    SliverFillRemaining(
                                      hasScrollBody: false,
                                      child: _buildEmptyState(),
                                    ),
                                  );
                                } else {
                                  slivers.add(
                                    SliverPadding(
                                      padding: EdgeInsets.fromLTRB(
                                        AppPadding.p16.w,
                                        AppPadding.p12.h,
                                        AppPadding.p16.w,
                                        AppPadding.p90.h,
                                      ),
                                      sliver: SliverList.separated(
                                        itemCount:
                                            filteredItems.length +
                                            (state.isLoadingMore ? 1 : 0),
                                        separatorBuilder: (_, _) =>
                                            SizedBox(height: AppSize.s12.h),
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                              if (index ==
                                                  filteredItems.length) {
                                                return const Center(
                                                  child: Padding(
                                                    padding: EdgeInsets.all(
                                                      AppPadding.p16,
                                                    ),
                                                    child:
                                                        CircularProgressIndicator(
                                                          color: ColorManager
                                                              .primary,
                                                        ),
                                                  ),
                                                );
                                              }

                                              final VoiceNoteModel item =
                                                  filteredItems[index];
                                              final bool isPlaying =
                                                  state.currentlyPlayingId ==
                                                  item.id;

                                              return _VoiceNoteCard(
                                                key: ValueKey<String>(item.id),
                                                item: item,
                                                isPlaying: isPlaying,
                                                playbackProgress: isPlaying
                                                    ? state.playbackProgress
                                                    : 0.0,
                                                currentPosition: isPlaying
                                                    ? state.currentPosition
                                                    : Duration.zero,
                                                totalDuration: isPlaying
                                                    ? state.currentAudioDuration
                                                    : Duration.zero,
                                                onTogglePlay: () =>
                                                    _toggleAudioPreview(item),
                                                onTap: () =>
                                                    _navigateToDetails(item.id),
                                              );
                                            },
                                      ),
                                    ),
                                  );
                                }
                              }

                              return CustomScrollView(
                                controller: _scrollController,
                                scrollCacheExtent:
                                    const ScrollCacheExtent.pixels(600),
                                physics: const AlwaysScrollableScrollPhysics(
                                  parent: BouncingScrollPhysics(),
                                ),
                                slivers: slivers,
                              );
                            },
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p12.h,
      ),
      decoration: const BoxDecoration(
        color: ColorManager.surface,
        border: Border(
          bottom: BorderSide(color: ColorManager.border, width: AppSize.s1),
        ),
      ),
      child: Row(
        children: <Widget>[
          IconButton(
            onPressed: () {
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              }
            },
            style: IconButton.styleFrom(
              backgroundColor: ColorManager.surfaceVariant,
              shape: const CircleBorder(),
            ),
            icon: SvgPicture.asset(
              IconAssets.arrowLeft,
              width: AppSize.s18.r,
              height: AppSize.s18.r,
              colorFilter: const ColorFilter.mode(
                ColorManager.textPrimary,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(width: AppSize.s12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  AppStrings.voiceNotesTitle,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
                SizedBox(height: AppSize.s2.h),
                Text(
                  AppStrings.voiceNotesSubtitle,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s11,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p10.w,
              vertical: AppPadding.p6.h,
            ),
            decoration: BoxDecoration(
              color: ColorManager.lightPrimary,
              borderRadius: BorderRadius.circular(AppRadius.r20.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                SvgPicture.asset(
                  IconAssets.mic,
                  width: AppSize.s14.r,
                  height: AppSize.s14.r,
                  colorFilter: const ColorFilter.mode(
                    ColorManager.primary,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: AppSize.s4.w),
                BlocSelector<
                  GetListVoiceNotesCubit,
                  GetListVoiceNotesState,
                  int
                >(
                  selector: (GetListVoiceNotesState state) =>
                      state.data?.length ?? 0,
                  builder: (BuildContext context, int count) {
                    return Text(
                      "$count ملاحظة",
                      style: getBoldStyle(
                        color: ColorManager.primary,
                        fontSize: FontSize.s11,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Search & Filters ──────────────────────────────────────────────────────
  Widget _buildSearchAndFilters() {
    return Container(
      color: ColorManager.surface,
      padding: EdgeInsets.fromLTRB(
        AppPadding.p16.w,
        AppPadding.p4.h,
        AppPadding.p16.w,
        AppPadding.p12.h,
      ),
      child: Column(
        children: <Widget>[
          // Search Field
          Container(
            decoration: BoxDecoration(
              color: ColorManager.surfaceVariant,
              borderRadius: BorderRadius.circular(AppRadius.r12.r),
              border: Border.all(color: ColorManager.border),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (String val) {
                context.read<GetListVoiceNotesCubit>().onSearchChanged(val);
              },
              style: getRegularStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s13,
              ),
              decoration: InputDecoration(
                hintText: AppStrings.getVoiceNoteViewText1,
                hintStyle: getRegularStyle(
                  color: ColorManager.textTertiary,
                  fontSize: FontSize.s12,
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
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.clear_rounded,
                          size: AppSize.s16,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          context
                              .read<GetListVoiceNotesCubit>()
                              .onSearchChanged('');
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p12.w,
                  vertical: AppPadding.p12.h,
                ),
              ),
            ),
          ),

          SizedBox(height: AppSize.s10.h),

          // Filter Tabs
          BlocBuilder<GetListVoiceNotesCubit, GetListVoiceNotesState>(
            buildWhen: (GetListVoiceNotesState p, GetListVoiceNotesState c) =>
                p.selectedFilterIndex != c.selectedFilterIndex,
            builder: (BuildContext context, GetListVoiceNotesState state) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: List<Widget>.generate(_filterTabs.length, (
                    int index,
                  ) {
                    final bool isSelected = state.selectedFilterIndex == index;
                    return Padding(
                      padding: EdgeInsets.only(left: AppPadding.p6.w),
                      child: ChoiceChip(
                        label: Text(_filterTabs[index]),
                        selected: isSelected,
                        onSelected: (bool selected) {
                          if (selected) {
                            context.read<GetListVoiceNotesCubit>().changeFilter(
                              index,
                            );
                          }
                        },
                        selectedColor: ColorManager.primary,
                        backgroundColor: ColorManager.surfaceVariant,
                        labelStyle: isSelected
                            ? getBoldStyle(
                                color: ColorManager.white,
                                fontSize: FontSize.s12,
                              )
                            : getMediumStyle(
                                color: ColorManager.textSecondary,
                                fontSize: FontSize.s12,
                              ),
                        padding: EdgeInsets.symmetric(
                          horizontal: AppPadding.p12.w,
                          vertical: AppPadding.p6.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.r20.r),
                          side: BorderSide(
                            color: isSelected
                                ? ColorManager.primary
                                : ColorManager.border,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ── Floating Action Button ────────────────────────────────────────────────
  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        gradient: ColorManager.primaryGradient,
        borderRadius: BorderRadius.circular(AppRadius.r28.r),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ColorManager.primary.withAlpha(90),
            blurRadius: AppSize.s16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: _navigateToCreate,
          borderRadius: BorderRadius.circular(AppRadius.r28.r),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p18.w,
              vertical: AppPadding.p12.h,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                SvgPicture.asset(
                  IconAssets.mic,
                  width: AppSize.s20.r,
                  height: AppSize.s20.r,
                  colorFilter: const ColorFilter.mode(
                    ColorManager.white,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: AppSize.s8.w),
                Text(
                  AppStrings.getVoiceNoteViewText2,
                  style: getBoldStyle(
                    color: ColorManager.white,
                    fontSize: FontSize.s14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Empty State ───────────────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppPadding.p24.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: AppSize.s72.r,
              height: AppSize.s72.r,
              decoration: const BoxDecoration(
                color: ColorManager.lightPrimary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(
                  IconAssets.mic,
                  width: AppSize.s36.r,
                  height: AppSize.s36.r,
                  colorFilter: const ColorFilter.mode(
                    ColorManager.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(height: AppSize.s16.h),
            Text(
              AppStrings.noVoiceNotesTitle,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s16,
              ),
            ),
            SizedBox(height: AppSize.s6.h),
            Text(
              AppStrings.noVoiceNotesSubtitle,
              textAlign: TextAlign.center,
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s12,
                height: AppSize.s1_4,
              ),
            ),
            SizedBox(height: AppSize.s20.h),
            ElevatedButton.icon(
              onPressed: _navigateToCreate,
              icon: const Icon(Icons.mic_rounded, color: ColorManager.white),
              label: Text(
                AppStrings.recordFirstVoiceNote,
                style: getBoldStyle(
                  color: ColorManager.white,
                  fontSize: FontSize.s13,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p20.w,
                  vertical: AppPadding.p12.h,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.r12.r),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Error State ───────────────────────────────────────────────────────────
  Widget _buildErrorState(String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppPadding.p24.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.error_outline_rounded,
              color: ColorManager.error,
              size: AppSize.s48,
            ),
            SizedBox(height: AppSize.s12.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: getMediumStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s14,
              ),
            ),
            SizedBox(height: AppSize.s16.h),
            ElevatedButton(
              onPressed: () =>
                  context.read<GetListVoiceNotesCubit>().getListVoiceNotes(),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.r10.r),
                ),
              ),
              child: Text(
                AppStrings.retry,
                style: getBoldStyle(
                  color: ColorManager.white,
                  fontSize: FontSize.s13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Voice Note Card Component (Figma Node 3:1535 compliant)
// ─────────────────────────────────────────────────────────────────────────────
class _VoiceNoteCard extends StatefulWidget {
  final VoiceNoteModel item;
  final bool isPlaying;
  final double playbackProgress;
  final Duration currentPosition;
  final Duration totalDuration;
  final VoidCallback onTogglePlay;
  final VoidCallback onTap;

  const _VoiceNoteCard({
    super.key,
    required this.item,
    required this.isPlaying,
    required this.playbackProgress,
    required this.currentPosition,
    required this.totalDuration,
    required this.onTogglePlay,
    required this.onTap,
  });

  @override
  State<_VoiceNoteCard> createState() => _VoiceNoteCardState();
}

class _VoiceNoteCardState extends State<_VoiceNoteCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: AppAnimation.waveformPulse,
    );
    if (widget.isPlaying) _waveController.repeat();
  }

  @override
  void didUpdateWidget(_VoiceNoteCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !oldWidget.isPlaying) {
      _waveController.repeat();
    } else if (!widget.isPlaying && oldWidget.isPlaying) {
      _waveController.stop();
      _waveController.reset();
    }
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  /// الوقت المتبقي بصيغة mm:ss
  String _formatRemaining() {
    if (!widget.isPlaying || widget.totalDuration == Duration.zero) {
      return '--:--';
    }
    final Duration remaining = widget.totalDuration - widget.currentPosition;
    if (remaining.isNegative || remaining == Duration.zero) return '00:00';
    final String mins = remaining.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    final String secs = remaining.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    return '$mins:$secs';
  }

  _TypeVisuals _getTypeVisuals(String type) {
    switch (type.toLowerCase()) {
      case 'sale':
        return _TypeVisuals(
          label: AppStrings.quickSale,
          color: ColorManager.success,
          container: ColorManager.successContainer,
          icon: IconAssets.shoppingBag,
        );
      case 'purchase':
        return _TypeVisuals(
          label: AppStrings.quickPurchase,
          color: ColorManager.error,
          container: ColorManager.errorContainer,
          icon: IconAssets.arrowUpRight,
        );
      case 'installmentcollection':
      case 'collection':
        return _TypeVisuals(
          label: AppStrings.createVoiceNoteViewText7,
          color: ColorManager.secondary,
          container: ColorManager.lightSecondary,
          icon: IconAssets.arrowDownLeft,
        );
      case 'installmentpayment':
      case 'payment':
        return _TypeVisuals(
          label: AppStrings.createVoiceNoteViewText8,
          color: ColorManager.voiceNotePurple,
          container: ColorManager.voiceNoteContainer,
          icon: IconAssets.walletCards,
        );
      default:
        return _TypeVisuals(
          label: widget.item.operationTypeLabel.isNotEmpty
              ? widget.item.operationTypeLabel
              : AppStrings.transactionByIdViewText8,
          color: ColorManager.primary,
          container: ColorManager.lightPrimary,
          icon: IconAssets.receiptText,
        );
    }
  }

  DateTime _parseToLocal(String raw) => parseServerTime(raw);

  String _formatDate(String dateString) {
    if (dateString.isEmpty) return '';
    try {
      final DateTime parsed = _parseToLocal(dateString);
      return intl.DateFormat('yyyy/MM/dd', 'ar').format(parsed);
    } catch (_) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    final _TypeVisuals visuals = _getTypeVisuals(widget.item.operationType);
    final String formattedDate = _formatDate(
      widget.item.operationDate.isNotEmpty
          ? widget.item.operationDate
          : widget.item.createdAt,
    );

    return Container(
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(
          color: widget.isPlaying
              ? ColorManager.primary.withAlpha(80)
              : ColorManager.border,
          width: widget.isPlaying ? 1.5 : 1,
        ),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.shadowLight,
            blurRadius: AppSize.s10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(AppRadius.r16.r),
          child: Padding(
            padding: EdgeInsets.all(AppPadding.p14.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Top Row: Type Badge + Date + Amount
                Padding(
                  padding: const EdgeInsets.all(AppPadding.p8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppPadding.p8.w,
                          vertical: AppPadding.p4.h,
                        ),
                        decoration: BoxDecoration(
                          color: visuals.container,
                          borderRadius: BorderRadius.circular(AppRadius.r8.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            SvgPicture.asset(
                              visuals.icon,
                              width: AppSize.s12.r,
                              height: AppSize.s12.r,
                              colorFilter: ColorFilter.mode(
                                visuals.color,
                                BlendMode.srcIn,
                              ),
                            ),
                            SizedBox(width: AppSize.s4.w),
                            Text(
                              visuals.label,
                              style: getBoldStyle(
                                color: visuals.color,
                                fontSize: FontSize.s11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: <Widget>[
                          if (formattedDate.isNotEmpty) ...<Widget>[
                            Text(
                              formattedDate,
                              style: getRegularStyle(
                                color: ColorManager.textTertiary,
                                fontSize: FontSize.s11,
                              ),
                            ),
                            SizedBox(width: AppSize.s10.w),
                          ],
                          Text(
                            "${widget.item.amount} ${AppStrings.egp}",
                            style: getBoldStyle(
                              color: ColorManager.textPrimary,
                              fontSize: FontSize.s15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: AppSize.s12.h),

                // Middle: Contact / Party
                Row(
                  children: <Widget>[
                    Container(
                      width: AppSize.s32.r,
                      height: AppSize.s32.r,
                      decoration: const BoxDecoration(
                        color: ColorManager.surfaceVariant,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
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
                    ),
                    SizedBox(width: AppSize.s8.w),
                    Expanded(
                      child: Text(
                        widget.item.contactName.isNotEmpty
                            ? widget.item.contactName
                            : AppStrings.getVoiceNoteByIdViewText6,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s13,
                        ),
                      ),
                    ),
                  ],
                ),

                if (widget.item.notes.isNotEmpty) ...<Widget>[
                  SizedBox(height: AppSize.s6.h),
                  Padding(
                    padding: EdgeInsets.only(right: AppPadding.p40.w),
                    child: Text(
                      widget.item.notes,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: getRegularStyle(
                        color: ColorManager.textSecondary,
                        fontSize: FontSize.s11,
                        height: AppSize.s1_3,
                      ),
                    ),
                  ),
                ],

                SizedBox(height: AppSize.s12.h),

                // Bottom Audio Player Bar
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p10.w,
                    vertical: AppPadding.p8.h,
                  ),
                  decoration: BoxDecoration(
                    color: widget.isPlaying
                        ? ColorManager.primary.withAlpha(12)
                        : ColorManager.surfaceVariant,
                    borderRadius: BorderRadius.circular(AppRadius.r10.r),
                    border: Border.all(
                      color: widget.isPlaying
                          ? ColorManager.primary.withAlpha(60)
                          : ColorManager.border,
                    ),
                  ),
                  child: Row(
                    children: <Widget>[
                      // زر تشغيل/إيقاف
                      GestureDetector(
                        onTap: widget.onTogglePlay,
                        child: Container(
                          width: AppSize.s32.r,
                          height: AppSize.s32.r,
                          decoration: BoxDecoration(
                            color: ColorManager.primary,
                            shape: BoxShape.circle,
                            boxShadow: widget.isPlaying
                                ? <BoxShadow>[
                                    BoxShadow(
                                      color: ColorManager.primary.withAlpha(80),
                                      blurRadius: AppSize.s8,
                                      spreadRadius: AppSize.s1,
                                    ),
                                  ]
                                : <BoxShadow>[],
                          ),
                          child: Center(
                            child: Icon(
                              widget.isPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              color: ColorManager.white,
                              size: AppSize.s18.r,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: AppSize.s10.w),

                      // Waveform + Progress
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            // Animated Waveform Bars (GPU CustomPaint inside RepaintBoundary — 0 rebuilds/frame)
                            RepaintBoundary(
                              child: SizedBox(
                                height: AppSize.s24.h,
                                width: double.infinity,
                                child: CustomPaint(
                                  painter: _VoiceWaveBarsPainter(
                                    animation: _waveController,
                                    isPlaying: widget.isPlaying,
                                    activeColor: ColorManager.primary,
                                    inactiveColor: ColorManager.borderDark,
                                    barWidth: AppSize.s2_5.w,
                                    cornerRadius: AppSize.s2.r,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: AppSize.s3.h),
                            // Progress bar
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppRadius.r3.r,
                              ),
                              child: LinearProgressIndicator(
                                value: widget.isPlaying
                                    ? widget.playbackProgress
                                    : 0.0,
                                backgroundColor: ColorManager.borderDark,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  ColorManager.primary,
                                ),
                                minHeight: AppSize.s2_5.h,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: AppSize.s8.w),

                      // عداد الوقت المتبقي
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          Text(
                            _formatRemaining(),
                            style: getMediumStyle(
                              color: widget.isPlaying
                                  ? ColorManager.primary
                                  : ColorManager.textSecondary,
                              fontSize: FontSize.s10,
                            ),
                          ),
                          if (!widget.isPlaying)
                            Icon(
                              Icons.chevron_left_rounded,
                              color: ColorManager.textSecondary,
                              size: AppSize.s16.r,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TypeVisuals {
  final String label;
  final Color color;
  final Color container;
  final String icon;

  _TypeVisuals({
    required this.label,
    required this.color,
    required this.container,
    required this.icon,
  });
}

class _VoiceWaveBarsPainter extends CustomPainter {
  static const int _barCount = 18;
  final Animation<double> animation;
  final bool isPlaying;
  final Color activeColor;
  final Color inactiveColor;
  final double barWidth;
  final double cornerRadius;
  final Paint _paint = Paint()..style = PaintingStyle.fill;

  _VoiceWaveBarsPainter({
    required this.animation,
    required this.isPlaying,
    required this.activeColor,
    required this.inactiveColor,
    required this.barWidth,
    required this.cornerRadius,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final double slotWidth = size.width / _barCount;
    final double centerY = size.height / 2;
    final double minBarH = (size.height * 0.125).clamp(2.5, size.height);
    final double maxBarH = (size.height * 0.875).clamp(minBarH, size.height);
    final Radius radius = Radius.circular(cornerRadius);

    for (int i = 0; i < _barCount; i++) {
      final double phase = (i / _barCount) * 2 * math.pi;
      final double sinVal = isPlaying
          ? (math.sin(animation.value * 2 * math.pi + phase) + 1) / 2
          : 0.25;
      final double barH = (minBarH + sinVal * (maxBarH - minBarH)).clamp(
        minBarH,
        maxBarH,
      );

      _paint.color = isPlaying
          ? activeColor.withAlpha((155 + (sinVal * 100)).toInt())
          : inactiveColor;

      final double left = slotWidth * (i + 0.5) - barWidth / 2;
      final double top = centerY - barH / 2;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, top, barWidth, barH),
          radius,
        ),
        _paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _VoiceWaveBarsPainter oldDelegate) =>
      oldDelegate.isPlaying != isPlaying ||
      oldDelegate.activeColor != activeColor ||
      oldDelegate.inactiveColor != inactiveColor ||
      oldDelegate.barWidth != barWidth ||
      oldDelegate.cornerRadius != cornerRadius;
}
