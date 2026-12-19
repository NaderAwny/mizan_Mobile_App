import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/color_manager.dart';

import 'company_flow_icons.dart';
import 'company_flow_models.dart';

/// كارت «شركتي دلوقتي» في الرئيسية — بالأيقونات الحقيقية.
/// الضغط عليه يفتح شاشة بناء الفلو لوحدها.
class CompanyNowCard extends StatelessWidget {
  const CompanyNowCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Material(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => context.push(Routes.companyFlowRoute),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: ColorManager.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Expanded(
                      child: Text(
                        'شركتي دلوقتي',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          color: ColorManager.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      'افتح الفلو ›',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: ColorManager.darkPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'ابنِ فلو التحصيل بنفسك، والوكيل يساعدك في الشات تحت اللوحة.',
                  style: TextStyle(
                    fontSize: 13,
                    color: ColorManager.textSecondary,
                  ),
                ),
                const SizedBox(height: 14),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: <Widget>[
                      _miniNode(CompanyFlowNodeType.triggerOverdue),
                      _connector(),
                      _miniNode(CompanyFlowNodeType.customerCard),
                      _connector(),
                      _miniNode(CompanyFlowNodeType.telegram),
                      _connector(),
                      _miniNode(CompanyFlowNodeType.geminiReply),
                      _connector(),
                      _miniNode(CompanyFlowNodeType.ownerApproval),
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

  Widget _miniNode(String type) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: ColorManager.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: ColorManager.borderDark),
          ),
          child: Center(child: CompanyFlowServiceIcon(type: type, size: 32)),
        ),
        const SizedBox(height: 4),
        Text(
          CompanyFlowNodeType.titleOf(type),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: ColorManager.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _connector() {
    return const Padding(
      padding: EdgeInsets.only(bottom: 18),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: 14,
            child: Divider(color: ColorManager.borderDark, thickness: 1.6),
          ),
          Icon(Icons.circle, size: 5, color: ColorManager.textTertiary),
          SizedBox(
            width: 14,
            child: Divider(color: ColorManager.borderDark, thickness: 1.6),
          ),
        ],
      ),
    );
  }
}
