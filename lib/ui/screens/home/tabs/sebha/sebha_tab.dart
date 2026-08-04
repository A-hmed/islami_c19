import 'package:flutter/material.dart';
import 'package:islami_c19/ui/utils/app_assets.dart';
import 'package:islami_c19/ui/utils/app_colors.dart';
import 'package:islami_c19/ui/utils/app_strings.dart';
import 'package:islami_c19/ui/utils/app_text_styles.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});
  
  @override
  State<StatefulWidget> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int currentIndex = 0;
  double turns = 0.0; 

  final List<String> tasabeeh = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
  ];

  void onSebhaPressed() {
    setState(() {
      counter++;
      turns += 0.035; 

      if (counter == 33) {
        counter = 0;
        currentIndex = (currentIndex + 1) % tasabeeh.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: Image.asset(
              AppAssets.sebhabg,
              fit: BoxFit.fill, 
            ),
          ),
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(
                    AppAssets.islamiLogo,
                    height: 171,
                  ),
                  Text(
                    AppStrings.Ayah,
                    style: AppTextStyles.white36Bold,
                    textAlign: TextAlign.center,
                  ),
                  GestureDetector(
                    onTap: onSebhaPressed,
                    child: SizedBox(
                      width: 300,
                      height: 360,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            bottom: 0,
                            child: AnimatedRotation(
                              turns: turns,
                              duration: const Duration(milliseconds: 300),
                              child: Image.asset(
                                AppAssets.sebhabody,
                                width: 280,
                                height: 280,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 15,
                            child: Image.asset(
                              AppAssets.sebhaHead,
                              width: 130,
                            ),
                          ),
                          Positioned(
                            top: 135, 
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  tasabeeh[currentIndex],
                                  style: AppTextStyles.white36Bold,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "$counter",
                                  style: AppTextStyles.white36Bold,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}