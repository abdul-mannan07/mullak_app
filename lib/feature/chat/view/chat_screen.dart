import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mullak_app/core/widgets/cutome_scaffold.dart';
import 'package:mullak_app/feature/home/controller/home_controller.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});
 // final ChatController controller = Get.find<ChatController>();

  @override
  Widget build(BuildContext context) {
    return CustomeScaffold(leadingText: "Good Morning", searchOntap: (){}, notiOntap: (){}, bodyWidget: Container(
    child: Text("chat screen"),
    ));
  }
}
