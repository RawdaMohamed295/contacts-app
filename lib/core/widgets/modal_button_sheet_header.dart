import 'dart:io';
import 'package:contacts/core/utils/app_assets.dart';
import 'package:contacts/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class ModalButtonSheetHeader extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final ValueNotifier<File?> pickedImage;
  const ModalButtonSheetHeader({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.pickedImage,
  });

  @override
  State<ModalButtonSheetHeader> createState() => _ModalButtonSheetHeaderState();
}

class _ModalButtonSheetHeaderState extends State<ModalButtonSheetHeader> {
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Expanded(
          flex: 35,
          child: GestureDetector(
            onTap: () async {
              final ImagePicker picker = ImagePicker();
              XFile? file = await picker.pickImage(source: ImageSource.gallery);
              if (file != null) {
                widget.pickedImage.value = File(file.path);
                setState(() {});
              }
            },
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1, color: AppColors.gold),
                borderRadius: BorderRadius.circular(28),
              ),
              child: widget.pickedImage.value == null
                  ? LottieBuilder.asset(
                      AppAnimations.imagePicker,
                      fit: BoxFit.cover,
                    )
                  : AspectRatio(
                      aspectRatio: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(28),
                        child: Image.file(
                          widget.pickedImage.value!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
            ),
          ),
        ),
        Expanded(
          flex: 65,
          child: Column(
            spacing: 4,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ValueListenableBuilder(
                valueListenable: widget.nameController,
                builder: (_, name, _) {
                  return Text(
                    name.text.isEmpty ? "User Name" : name.text,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gold,
                    ),
                  );
                },
              ),
              Divider(color: AppColors.gold),
              ValueListenableBuilder(
                valueListenable: widget.emailController,
                builder: (_, email, _) {
                  return Text(
                    email.text.isEmpty ? "example@email.com" : email.text,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gold,
                    ),
                  );
                },
              ),
              Divider(color: AppColors.gold),
              ValueListenableBuilder(
                valueListenable: widget.phoneController,
                builder: (_, phone, _) {
                  return Text(
                    phone.text.isEmpty ? "+200000000000" : phone.text,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gold,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
