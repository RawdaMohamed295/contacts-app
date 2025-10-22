import 'package:contacts/core/models/contact_model.dart';
import 'package:contacts/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class FloatingActionButtons extends StatelessWidget {
  final List<Contact> contacts;
  final Function onRemoveClicked;
  final Function onAddClicked;
  const FloatingActionButtons({
    super.key,
    required this.contacts,
    required this.onRemoveClicked,
    required this.onAddClicked,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Visibility(
          visible: contacts.isEmpty,
          child: FloatingActionButton(
            onPressed: () {
              onRemoveClicked();
            },
            backgroundColor: AppColors.red,
            child: Icon(Icons.delete_rounded, color: AppColors.white),
          ),
        ),
        Visibility(
          visible: contacts.length < 6,
          child: FloatingActionButton(
            onPressed: () {
              onAddClicked();
            },
            backgroundColor: AppColors.gold,
            child: Icon(Icons.add_rounded, color: AppColors.darkBlue),
          ),
        ),
      ],
    );
  }
}
