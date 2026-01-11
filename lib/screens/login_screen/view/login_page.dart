part of 'login_screen.dart';


class _SignInForm extends StatelessWidget {
  const _SignInForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Form(child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _EnterMobileTextFromField(),
        CustomDivider(height: 40),
        _EnterPasswordTextFromField(),
        CustomDivider(height: 20),
       // _ForgotPassworddButton(),
       CustomDivider(height: 60),
        _SignInButton(),
       SizedBox(height: 50,)
      ],
    ));
  }
}

class _ForgotPassworddButton extends StatelessWidget {
  const _ForgotPassworddButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      BlocBuilder<LoginScreenBloc, LoginScreenState>(
        //   buildWhen: (previous, current) => previous.notValidNumber!=current.notValidNumber,
          builder: (context, state) {
            return Align(
                alignment: Alignment.centerRight,
                child: Container(
                margin: EdgeInsets.all(10)
            ,
            child
            :
            ElevatedButton
            (
            onPressed
            : /*state.mobileNumber==""? ()=>context.read<SignInCubit>().checkMobileNumberValidation():*/
            //state.notValidNumber?null
            ()=>
            // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_){
            // return BlocProvider(
            // create: (context)=>ForgotPasswordBloc(context: context ),
            // child:const ForgotScreen() ,
            // );
            // }), (route) => false),
            print("")
              ,
            child: const Text("Forgot Password?",style: TextStyle(color: themeColor,fontSize: 18),textAlign: TextAlign.right,),
            style: ButtonStyle(
            backgroundColor: MaterialStatePropertyAll(Colors.transparent),
            shadowColor: MaterialStatePropertyAll(Colors.transparent),
            foregroundColor: MaterialStatePropertyAll(Colors.transparent),
            surfaceTintColor: MaterialStatePropertyAll(Colors.transparent),

            fixedSize: MaterialStateProperty.all(const Size.fromHeight(30)),
            shape: MaterialStateProperty.all(
            const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(4))))),
            )
            ,
            )
            ,
            );
          });
  }
}