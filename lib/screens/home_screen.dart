import 'package:contacts/core/models/contact_model.dart';
import 'package:contacts/core/utils/app_assets.dart';
import 'package:contacts/core/utils/app_colors.dart';
import 'package:contacts/core/widgets/contacts_button_sheet.dart';
import 'package:contacts/core/widgets/contacts_empty_list_widget.dart';
import 'package:contacts/core/widgets/floating_action_buttons.dart';
import 'package:contacts/core/widgets/grid_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Contact> contacts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        title: SvgPicture.asset(AppImages.logo),
      ),
      body: contacts.isEmpty
          ? const ContactsEmptyListWidget()
          : GridViewWidget(
              contacts: contacts,
              removeContact: _removeContactByIndex,
            ),

      floatingActionButton: FloatingActionButtons(
        contacts: contacts,
        onAddClicked: _showContactsButtonSheet,
        onRemoveClicked: _removeLastContact,
      ),
    );
  }

  void _removeLastContact() {
    contacts.removeLast();
    setState(() {});
  }

  void _removeContactByIndex(int index) {
    contacts.removeAt(index);
    setState(() {});
  }

  void _showContactsButtonSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.darkBlue,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: ContactsButtonSheet(
            contacts: contacts,
            onTap: () {
              setState(() {});
            },
          ),
        );
      },
    );
  }
}
