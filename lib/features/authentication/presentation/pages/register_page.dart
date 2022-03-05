part of '_pages.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends BaseStateful<RegisterPage> {
  final emailTextController = TextEditingController();
  final nameTextController = TextEditingController();
  final passwordTextController = TextEditingController();
  final phoneNumberTextController = TextEditingController();
  final provinceTextController = TextEditingController();
  final cityTextController = TextEditingController();

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return BaseAppBar(
      elevation: 0,
    );
  }

  @override
  ScaffoldAttribute buildAttribute() {
    return ScaffoldAttribute();
  }

  @override
  Widget buildNarrowLayout(BuildContext context, SizingInformation sizeInfo) {
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      children: [
        Text(
          'Sign Up',
          style: FontTheme.rubik20w500black1().copyWith(
            fontSize: 32,
          ),
        ),
        const HeightSize(8),
        Text(
          'To continue, please sign up',
          style: FontTheme.rubik16w400black1(),
        ),
        const HeightSize(14),
        InputField(
          controller: nameTextController,
          label: 'Name',
          isMandatory: true,
          hintText: 'Input Name',
          decoration: TextInputDecorator.outlined(),
        ),
        const HeightSize(20),
        InputField(
          controller: emailTextController,
          label: 'Email',
          isMandatory: true,
          hintText: 'Input Email',
          decoration: TextInputDecorator.outlined(),
        ),
        const HeightSize(20),
        InputField(
          controller: passwordTextController,
          label: 'Password',
          isMandatory: true,
          hintText: 'Input Password',
          obscureText: true,
          decoration: TextInputDecorator.outlined(),
        ),
        const HeightSize(20),
        InputField(
          controller: phoneNumberTextController,
          label: 'Phone Number',
          isMandatory: true,
          hintText: 'Input Phone Number',
          decoration: TextInputDecorator.outlined(),
        ),
        const HeightSize(20),
        InputField(
          controller: provinceTextController,
          label: 'Province',
          isMandatory: true,
          hintText: 'Input Province',
          decoration: TextInputDecorator.outlined(),
        ),
        const HeightSize(20),
        InputField(
          controller: cityTextController,
          label: 'City',
          isMandatory: true,
          hintText: 'Input City',
          decoration: TextInputDecorator.outlined(),
        ),
        const HeightSize(30),
        Button(
          text: 'Sign Up',
          textStyle: FontTheme.rubik16w500black1().copyWith(
            color: Colors.white,
          ),
          onPressed: () {},
        ),
      ],
    );
  }

  @override
  Widget buildWideLayout(BuildContext context, SizingInformation sizeInfo) {
    return buildNarrowLayout(context, sizeInfo);
  }

  @override
  void init() {}

  @override
  Future<bool> onBackPressed() async {
    return true;
  }
}
