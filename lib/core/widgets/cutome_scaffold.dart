import 'package:flutter/material.dart';
import 'package:mullak_app/core/Const/app_colors.dart';
import 'package:mullak_app/core/const/app_images.dart';

class CustomeScaffold extends StatelessWidget {
  final String leadingText;
  final VoidCallback searchOntap;
  final VoidCallback notiOntap;
  final Widget bodyWidget;
  const CustomeScaffold({
    super.key,
    required this.leadingText,
    required this.searchOntap,
    required this.notiOntap,
    required this.bodyWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.bgColor,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min, // shrink to fit children

            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      leadingText,
                      style: TextStyle(
                        fontFamily: 'IBM Plex Sans',
                        fontWeight: FontWeight.w400, // Regular
                        fontStyle: FontStyle.normal,
                        fontSize: 16,
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: AppColors.lightBg,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: InkWell(
                            onTap: searchOntap,
                            child: Center(
                              child: Image.asset(
                                AppImages.search,
                                height: 24,
                                width: 24,
                                fit: BoxFit
                                    .contain, // <-- ensures the image fits the size
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: AppColors.lightBg,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: InkWell(
                            onTap: searchOntap,
                            child: Center(
                              child: Image.asset(
                                AppImages.notification,
                                height: 24,
                                width: 24,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(padding: const EdgeInsets.all(8.0), child: bodyWidget),
            ],
          ),
        ),
      ),
    );
  }
}
