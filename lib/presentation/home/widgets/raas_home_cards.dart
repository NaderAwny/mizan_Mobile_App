import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/mizan_palette.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';

/// كروت مدخل RaaS على الهوم: فريق الوكلاء + الدفتر اللي بيتصوّر.
class RaasHomeCards extends StatelessWidget {
  const RaasHomeCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        _RaasCard(
          icon: Icons.groups_rounded,
          title: AppStrings.raasTeamTitle,
          subtitle: AppStrings.raasTeamCardHint,
          onTap: () => context.push(Routes.teamRoute),
        ),
        const SizedBox(height: 10),
        _RaasCard(
          icon: Icons.document_scanner_rounded,
          title: AppStrings.raasLedgerCardTitle,
          subtitle: AppStrings.raasLedgerCardHint,
          onTap: () => context.push(Routes.ledgerScanRoute),
        ),
      ],
    );
  }
}

class _RaasCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _RaasCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Card(
      color: p.surface,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: p.border),
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: p.primaryContainer,
          child: Icon(icon, color: p.primary),
        ),
        title: Text(
          title,
          style: getSemiBoldStyle(
            color: p.textPrimary,
            fontSize: FontSize.s14,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: getRegularStyle(
            color: p.textSecondary,
            fontSize: FontSize.s12,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          size: 16,
          color: p.textTertiary,
        ),
      ),
    );
  }
}
