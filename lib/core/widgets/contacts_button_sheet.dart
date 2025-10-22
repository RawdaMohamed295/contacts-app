import 'dart:io';

import 'package:contacts/core/models/contact_model.dart';
import 'package:contacts/core/utils/app_colors.dart';
import 'package:contacts/core/utils/app_validator.dart';
import 'package:contacts/core/widgets/custom_text_form_field.dart';
import 'package:contacts/core/widgets/modal_button_sheet_header.dart';
import 'package:flutter/material.dart';

class ContactsButtonSheet extends StatefulWidget {
  final List<Contact> contacts;
  final Function onTap;
  const ContactsButtonSheet({
    super.key,
    required this.contacts,
    required this.onTap,
  });

  @override
  State<ContactsButtonSheet> createState() => _ContactsButtonSheetState();
}

class _ContactsButtonSheetState extends State<ContactsButtonSheet> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final ValueNotifier<File?> pickedImage = ValueNotifier(null);

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Column(
        spacing: 16,
        mainAxisSize: MainAxisSize.min,
        children: [
          ModalButtonSheetHeader(
            nameController: nameController,
            emailController: emailController,
            phoneController: phoneController,
            pickedImage: pickedImage,
          ),
          Form(
            key: formKey,
            child: Column(
              spacing: 8,
              children: [
                CustomTextFormField(
                  controller: nameController,
                  hintText: 'Enter User Name',
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  validator: (name) => AppValidator.nameValidator(name),
                ),
                CustomTextFormField(
                  controller: emailController,
                  hintText: 'Enter User Email',
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: (email) => AppValidator.emailValidator(email),
                ),
                CustomTextFormField(
                  controller: phoneController,
                  hintText: 'Enter User Phone',
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  validator: (phone) => AppValidator.phoneValidator(phone),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                widget.contacts.add(
                  Contact(
                    name: nameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    image: pickedImage.value,
                  ),
                );
                widget.onTap();
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.darkBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(16),
              ),
              maximumSize: Size(double.infinity, 56),
            ),
            child: Text(
              'Enter User',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
    );
  }
}
