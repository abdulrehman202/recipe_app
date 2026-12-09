import 'package:recipe_app/View/all_libs.dart';

class SignUpScreen extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  SignUpScreen({super.key});

  @override
  
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<SignUpProvider>(builder: (context, user,_) => _body(context, user)) ,
    );
  }

  Widget _body(BuildContext context, SignUpProvider provider) {
    return IgnorePointer(
      ignoring: provider.loading,
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: Container(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                const SizedBox(height: 40,),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                          text: 'Create account\n',
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium!
                              .copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,fontSize: 30)),
                      TextSpan(
                        text: WELCOME_MSG,
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall!
                            .copyWith(color: Colors.black, fontSize: 20),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10
                ),
                CustomTextField(lbl: 'Email',textInputType: TextInputType.emailAddress,controller: _emailController,),
                CustomTextField(lbl: 'Password',textInputType: TextInputType.visiblePassword, controller: _passwordController,),
                CustomTextField(lbl: 'Confirm Password',textInputType: TextInputType.visiblePassword,controller: _confirmPasswordController,),
                const SizedBox(
                  height: 10
                ),
                SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: FilledButton(
                        onPressed: () async{
                          if(_formKey.currentState!.validate())
                          {
                            if(provider.checkValues(_emailController.text,_passwordController.text,_confirmPasswordController.text)){
            
                          var res = await provider.registerUser(_emailController.text,_passwordController.text,_confirmPasswordController.text);
                          res.fold(ifLeft: (l)=>
                          mySnackBar(context, l.toString()),ifRight: (r){
                            _emailController.clear();
                            _passwordController.clear();
                            _confirmPasswordController.clear();
                            Navigator.push(context, MaterialPageRoute(builder: (builder)=> ProfileSetupScreen(uid: r,)));
                            
                            });}
                        else{
                          mySnackBar(context, provider.msg);
                        }
                          }
                          
                        }, child: provider.loading?CustomProgressIndicator(): const Text('Sign Up'))),
                
                Container(
                  margin: const EdgeInsets.only(top: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Already a member?'),
                      TextButton(
                          onPressed: () 
                          {
                             Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (builder) => LoginScreen()));
                          },
                          child: Text(
                            'Sign In',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(color:  YELLOW_LABEL_COLOR),
                          )),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

}