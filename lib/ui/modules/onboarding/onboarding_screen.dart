import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:islami_c19/ui/utils/app_assets.dart';
import 'package:islami_c19/ui/screens/home/home.dart';
import 'package:islami_c19/ui/utils/app_colors.dart';
import 'package:islami_c19/ui/utils/app_strings.dart';
import 'package:islami_c19/ui/utils/app_text_styles.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class OnboardingScreen extends StatefulWidget{
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState()=> _OnboardindScreenState();
}
class _OnboardindScreenState extends State<OnboardingScreen>{
  final PageController _pageController=PageController();
  int _currentIndex=0;
  //هنعمل قايمه شايله كل شاشات الاونبوردينج كلها بحيث لو شيلنا او زودنا حاجه يتحدث من نفسه
  late final List<Widget> _OnboardingPages=[
    Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Image.asset(AppAssets.welcomeLogo,width: 372,),
          const SizedBox(height: 32,),
          Text(AppStrings.welcome_text,
          style: AppTextStyles.gold24Bold,),
          const Spacer(),
        ],
      ),
    ),
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Image.asset(AppAssets.mosque1,width: 398,),
          const SizedBox(height: 32,),
          Text(AppStrings.welcome_text2,
          style: AppTextStyles.gold24Bold,
          textAlign: TextAlign.center,),
          const SizedBox(height: 20,),
          Text(AppStrings.community_welcome_message,
          style: AppTextStyles.gold20Bold,
          textAlign: TextAlign.center,),
          const Spacer(),
        ],
      ),
    ),
    Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Image.asset(AppAssets.quran,width: 398,),
          const SizedBox(height: 30,),
          Text(AppStrings.reading,style: AppTextStyles.gold24Bold,textAlign: TextAlign.center,),
          const SizedBox(height: 40,),
          Text(AppStrings.reading_text,style: AppTextStyles.gold16Bold,textAlign: TextAlign.center,
          
          ),
          const Spacer(),
        ],
      ),
    ),
    Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Image.asset(AppAssets.bearish,width: 298,),
          const SizedBox(height: 16,),
          Text(AppStrings.bearish,
          style: AppTextStyles.gold24Bold,textAlign: TextAlign.center,),
          const SizedBox(height: 30,),
          Text(AppStrings.bearish_text,
          style: AppTextStyles.gold16Bold,
          textAlign: TextAlign.center,),
          const Spacer(),

        

        ],
      ),

    ),
     Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                const Spacer(),
               
                Image.asset(AppAssets.radio,width: 200,),
                const SizedBox(height: 20,),
                Text(AppStrings.holy,style: AppTextStyles.gold24Bold,
                textAlign: TextAlign.center,),
                const SizedBox(height: 40,),
                Text(AppStrings.holy_text,style:AppTextStyles.gold16Bold,
                textAlign: TextAlign.center,),
                
                const Spacer(),
              //const SizedBox(height: 40,),

              ],
            ),
          )
  ];

  
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: PreferredSize(preferredSize: 
      const Size.fromHeight(140), 
      child: AppBar(
        backgroundColor: AppColors.black,
        flexibleSpace: SafeArea(child: 
        Container(
          padding: EdgeInsets.only(top: 20),
          alignment: Alignment.center,
          child: Image.asset(AppAssets.islamiLogo,
          width: 291,
          height: 171,
          fit: BoxFit.contain,),
        )),
      )),
    
   
    
      //we use(page view) to swipe among screens
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index){
                  setState(() {
                     _currentIndex=index;
                  });
                 
                },
                children: _OnboardingPages,),),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        
                        _currentIndex==0?const SizedBox(width: 50,):
                        TextButton(onPressed: (){
                          _pageController.previousPage(duration: const Duration(
                            milliseconds: 300,
                          ), curve: Curves.easeInOut,);
                        }, child: 
                        Text(AppStrings.back,
                        style: AppTextStyles.gold16Bold,),
                        ),
                    
                  

                    
                  
                    SmoothPageIndicator(
                        controller: _pageController, //ربطناه بالكنترولر بتاعنا
                        count: _OnboardingPages.length, // بيعد لوحده حسب عدد الصفحات
                        effect: const ExpandingDotsEffect(
                          dotHeight: 8,          
                          dotWidth: 8,           // عرضها وهي مدورة
                          expansionFactor: 3,    // لما تبقى بيضاويه هتبقي قد عرضها 3 مرات
                          spacing: 6,            // المسافة بين النقط
                          dotColor: AppColors.grey,      
                          activeDotColor: AppColors.gold,
                        ),
                        ),
                  
                  TextButton (onPressed: () async{
                    if(_currentIndex<_OnboardingPages.length-1){
                    _pageController.nextPage(duration: Duration(
                        milliseconds: 300
                      ), curve: Curves.easeInOut);
                    }else{
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool("onboarding_seen", true);

                      if(mounted){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const HomeScreen()),);
                      }

                    }
                  }, child: 
                  
                Text(
                _currentIndex==_OnboardingPages.length-1?
                AppStrings.finish:AppStrings.next,
                style: AppTextStyles.gold16Bold,
                textAlign: TextAlign.end,),),
                
                    
                    ],
                
              ),
      
            
          
              ),
            
          ],
        
        ),
          
      ),
    
      );
        

      
    
  }
}