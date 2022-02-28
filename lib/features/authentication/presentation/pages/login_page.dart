part of '_pages.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends BaseStateful<LoginPage> {
  final emailTextController = TextEditingController();
  final passwordTextController = TextEditingController();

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
          'SignIn',
          style: FontTheme.rubik20w500black1().copyWith(
            fontSize: 32,
          ),
        ),
        const HeightSize(8),
        Text(
          'To continue, please sign in',
          style: FontTheme.rubik16w400black1(),
        ),
        const HeightSize(14),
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
        const HeightSize(16),
        Text(
          r'''
Password contains 8 alfanumeric characters with one capital (A-Z) and one special characters (!@#\$%^&*.)''',
          style: FontTheme.rubik12w400black1(),
        ),
        const HeightSize(30),
        Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: () {},
            child: Text(
              'Forgot Password?',
              style: FontTheme.rubik14w500black1(),
            ),
          ),
        ),
        const HeightSize(10),
        Button(
          text: 'Sign In',
          textStyle: FontTheme.rubik16w500black1().copyWith(
            color: Colors.white,
          ),
          onPressed: _signIn,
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

  Future<void> _signIn() async {
    context.l10n;
    final theme = context.theme;
    context.focusScopeNode.unfocus();
    unawaited(
      nav.navigateTo(
        Scaffold(
          body: Container(
            color: theme.primaryColor,
          ),
        ),
      ),
    );
    nav.pop<void>();
    unawaited(nav.pushReplacement(const LoginPage()));
    nav.popUntil('mockRouteName');
  }
}
