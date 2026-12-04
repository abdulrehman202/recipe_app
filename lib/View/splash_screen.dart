import 'package:recipe_app/View/all_libs.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                     BASE_IMG_PATH +  SPLASH_IMAGE,
                  ),
                  fit: BoxFit.fill)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                   BASE_IMG_PATH +  CHEF_HAT_ICON),
              Text(
                '100K+ Premium Recipes',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 70,),
              Text(
                'Get\nCooking',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
 const             SizedBox(height: 10,),
              Text(
                'Simple way to find Tasty Recipe',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Container(
                margin: const EdgeInsets.only(top: 50),
                child: FilledButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (builder) => LoginScreen()));
                  },
                  child: Wrap(
                    direction: Axis.horizontal,
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          'Start Cooking',
                          style:
                              Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      const ImageIcon(AssetImage( BASE_IMG_PATH +
                           ARROW_RIGHT)),
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
