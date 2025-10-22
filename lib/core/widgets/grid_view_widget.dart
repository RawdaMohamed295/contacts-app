import 'package:contacts/core/models/contact_model.dart';
import 'package:contacts/core/widgets/container_card_widget.dart';
import 'package:flutter/material.dart';

class GridViewWidget extends StatelessWidget {
  final List<Contact> contacts;
  final Function removeContact;
  const GridViewWidget({
    super.key,
    required this.contacts,
    required this.removeContact,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: contacts.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: .65,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        return ContainerCardWidget(
          contact: contacts[index],
          onDeleteClicked: () {
            removeContact(index);
          },
        );
      },
    );
  }
}
