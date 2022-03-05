part of '_pages.dart';

class AuthenticationPage extends StatefulWidget {
  const AuthenticationPage({Key? key}) : super(key: key);

  @override
  _AuthenticationPageState createState() => _AuthenticationPageState();
}

class _AuthenticationPageState extends BaseStateful<AuthenticationPage> {
  final pageController = PageController();

  int currentIndex = 0;
  Timer? _timer;
  List<SliderData> sliders = <SliderData>[
    SliderData(
      image: 'assets/images/onboarding.png',
      title: 'Trique',
      description: '''
Mengantri kini menjadi lebih
mudah bersama Trique''',
    ),
    SliderData(
      image: 'assets/images/onboarding.png',
      title: 'Trique',
      description: '''
Mengantri kini menjadi lebih
mudah bersama Trique''',
    ),
  ];

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return null;
  }

  @override
  ScaffoldAttribute buildAttribute() {
    return ScaffoldAttribute();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget buildNarrowLayout(BuildContext context, SizingInformation sizeInfo) {
    final size = sizeInfo.screenSize;
    AppLogger.i(size.toString());
    return SafeArea(
      child: ListView(
        children: [
          HeightSize(size.height * .05),
          Container(
            constraints: const BoxConstraints(
              maxWidth: 90,
              maxHeight: 30,
              minHeight: 24,
              minWidth: 80,
            ),
            child: Image.asset('assets/images/raw_logo.png'),
          ),
          Container(
            constraints: BoxConstraints(
              maxHeight: size.height * .5,
            ),
            child: AspectRatio(
              aspectRatio: .9,
              child: PageView.builder(
                controller: pageController,
                onPageChanged: (int index) async {
                  setState(() => currentIndex = index);
                  await Future<void>.delayed(const Duration(milliseconds: 400));
                },
                itemCount: sliders.length,
                itemBuilder: (context, index) {
                  final slider = sliders[index];
                  return PageSlider(
                    slider: slider,
                  );
                },
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              sliders.length,
              (index) => buildDot(index, context),
            ),
          ),
          const HeightSize(35),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Button(
                  text: 'Masuk',
                  borderRadius: BorderRadius.circular(200),
                  buttonType: ButtonType.outlined,
                  hasBorder: true,
                  onPressed: () => nav.push(const LoginPage()),
                ),
                const HeightSize(12),
                Button(
                  text: 'Daftar',
                  borderRadius: BorderRadius.circular(200),
                  buttonType: ButtonType.outlined,
                  hasBorder: true,
                  onPressed: () => nav.push(const RegisterPage()),
                ),
                const HeightSize(40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget buildWideLayout(BuildContext context, SizingInformation sizeInfo) {
    return buildNarrowLayout(context, sizeInfo);
  }

  @override
  void init() {
    _timer = Timer.periodic(const Duration(milliseconds: 5500), (Timer timer) {
      if (currentIndex < 2) {
        currentIndex++;
      } else {
        currentIndex = 0;
      }

      pageController.animateToPage(
        currentIndex,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Future<bool> onBackPressed() async {
    return true;
  }

  AnimatedContainer buildDot(int index, BuildContext context) {
    final isSelected = currentIndex == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 8,
      width: 8,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isSelected ? BaseColors.primary : BaseColors.disableColor,
      ),
    );
  }
}

class PageSlider extends StatelessWidget {
  const PageSlider({
    Key? key,
    required this.slider,
  }) : super(key: key);

  final SliderData slider;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            constraints: BoxConstraints(
              maxHeight: size.height * .3,
              minHeight: size.height * .1,
            ),
            child: Image.asset(slider.image),
          ),
          const HeightSize(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Text(
                  slider.title,
                  style: FontTheme.rubik20w500black1(),
                  textAlign: TextAlign.center,
                ),
                const HeightSize(12),
                Text(
                  slider.description,
                  style: FontTheme.rubik14w400black4(),
                  textAlign: TextAlign.center,
                ),
                // const HeightSize(20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SliderData {
  SliderData({
    required this.image,
    required this.title,
    required this.description,
  });

  String image;
  String title;
  String description;
}
