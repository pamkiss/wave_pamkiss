import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Widget> _pages = [
    onboardingScreen(
      title: "Social",
      description:
          "Amet minim mollit non deserunt ullamco est sit aliquet sint. Velit offi. Exercitation veniam consequat sunt nostrud amet.",
      imagePath: "assets/social.png",
    ),
    onboardingScreen(
      title: "School Event",
      description:
          "Amet minim mollit non deserunt ullamco est sit aliquet sint. Velit offi. Exercitation veniam consequat sunt nostrud amet.",
      imagePath: "assets/event.png",
    ),
    onboardingScreen(
      title: "Market",
      description:
          "Amet minim mollit non deserunt ullamco est sit aliquet sint. Velit offi. Exercitation veniam consequat sunt nostrud amet.",
      imagePath: "assets/Group 177.png",
    ),
    onboardingScreen(
      title: "Add-On",
      description:
          "Amet minim mollit non deserunt ullamco est sit aliquet sint. Velit offi. Exercitation veniam consequat sunt nostrud amet.",
      imagePath: "assets/Group.png",
    ),
  ];

   void _skip() {
    _pageController.animateToPage(
      _pages.length, 
      duration: Duration(
        milliseconds: 500), curve: Curves.easeInOut);
   }

    void _onNext() {
      if(_currentIndex < _pages.length - 1) {
        _pageController.nextPage(
          duration: Duration(
            milliseconds: 500), 
            curve: Curves.easeInOut);
      } else { 
        _onLetsProceed();
      }
    }

    void _onLetsProceed() {
       Navigator.push(
        context, MaterialPageRoute(
          builder: (context)=> Scaffold(
            body: Center(
              child: Text(
                "WelcomeScreen",
                 style: TextStyle(fontSize: 25),
                 ),
              ),
        )));
    }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) => _pages[index],
            ),
            _currentIndex == _pages.length - 1
                ? SizedBox.shrink()
                : Positioned(
                    bottom: 20,
                    left: 20,
                    child: TextButton(
                      onPressed: _skip,
                      child: Text(
                        "Skip",
                        style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 18,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
            Positioned(
                bottom: 20,
                right: 20,
                child: TextButton(
                  onPressed: _onNext,
                  child: Text(
                    _currentIndex == _pages.length - 1
                        ? "Let's Proceed"
                        : "Next",
                    style: TextStyle(
                        color: Colors.blue,
                        fontSize: 18,
                        fontWeight: FontWeight.w600),
                  ),
                )),
            Positioned(
                left: 0,
                right: 0,
                top: 30,
                child: Center(
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    count: _pages.length,
                    effect: WormEffect(
                        dotHeight: 12,
                        dotWidth: 12,
                        dotColor: Colors.grey,
                        activeDotColor: Colors.blue),
                  ),
                ))
          ],
        ));
  }
}

class onboardingScreen extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;
  const onboardingScreen(
      {super.key,
      required this.title,
      required this.description,
      required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(imagePath, height: 350),
        SizedBox(height: 30),
        Text(
          title,
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 20),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colors.grey[700]),
          ),
        )
      ],
    );
  }
}
