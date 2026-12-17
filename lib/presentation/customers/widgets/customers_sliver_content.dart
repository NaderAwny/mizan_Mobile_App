import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_cubit.dart';
import 'package:mizan/presentation/customers/widgets/alphabet_section_header.dart';
import 'package:mizan/presentation/customers/widgets/contact_card.dart';
import 'package:mizan/presentation/customers/widgets/vip_contact_card.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class CustomersSliverContent extends StatelessWidget {
  final List<Contact> contacts;
  final List<Object> flatRows;
  final bool isVipMode;
  final ValueChanged<String> onNavigateToProfile;
  final ValueChanged<Contact> onConfirmDelete;

  const CustomersSliverContent({
    super.key,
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
        padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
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
      padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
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
