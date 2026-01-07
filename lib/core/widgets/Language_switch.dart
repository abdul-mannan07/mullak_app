import 'package:flutter/material.dart';
import 'package:mullak_app/core/const/app_colors.dart';

class LanguageSwitch extends StatelessWidget {
   final bool isEnglish;
     final VoidCallback onEnglishTap;
  final VoidCallback onArabicTap;
  const LanguageSwitch({super.key, required this.isEnglish, required this.onEnglishTap, required this.onArabicTap});

  @override
  Widget build(BuildContext context) {
    return  Container( 
                        width: 150,
                        height: 45,
                        //padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xffEFEDE8),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Stack(
                          children: [
                            AnimatedAlign(
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeInOut,
                              alignment: isEnglish
                                  ? Alignment.centerLeft
                                  : Alignment.centerRight,
                              child: Container(
                                width: 75,
                                height: 45,
                                decoration: BoxDecoration(
                                  color: AppColors.switchColor,
                                  borderRadius: BorderRadius.circular(100),
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: onEnglishTap,
                                    child: Center(
                                      child: Text(
                                        "EN",
                                        style: TextStyle(
                                          color: isEnglish
                                              ? Colors.white
                                              : Colors.black54,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: onArabicTap,
                                    child: Center(
                                      child: Text(
                                        "العربية",
                                        style: TextStyle(
                                          color: !isEnglish
                                              ? Colors.white
                                              : Colors.black54,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ) ;
  }
}