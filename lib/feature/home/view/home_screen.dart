import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mullak_app/core/Const/app_colors.dart';
import 'package:mullak_app/core/const/app_images.dart';

import 'package:mullak_app/core/widgets/cutome_scaffold.dart';
import 'package:mullak_app/feature/home/controller/home_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return CustomeScaffold(
      leadingText: "Good Morning",
      searchOntap: () {},
      notiOntap: () {},
      bodyWidget: SingleChildScrollView(
        child: Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 181 / 139, // width / height ratio
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: controller.imgList.length,
              itemBuilder: (context, index) {
                final label = controller.textList[index];
                final ticketCounter = controller.ticketMap[label]; // nullable

                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(34),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x1A000000), // 0x1A = 10% opacity black
                        offset: Offset(0, 4),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min, // shrink to fit children
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        controller.imgList[index],
                        height: 45,
                        width: 45,
                      ),
                      SizedBox(height: 3),
                      Text(
                        label,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 3),
                      if (ticketCounter != null)
                        Obx(() {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                label == "Residents"
                                    ? "Active Residents: "
                                    : "Active Tickets: ",
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                ticketCounter.toString(),
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          );
                        }),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 10),
            Text(
              "Recent Activities",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.darkBg,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
