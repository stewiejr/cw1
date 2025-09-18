import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// The main app widget.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Flutter Counter & Image Toggle',
      home: MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// This is the main screen widget, and it can change its state.
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// This class holds the state and UI for the main screen.
// 'with SingleTickerProviderStateMixin' is needed for animations.
class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  // --- State Variables ---
  int _counter = 0;
  bool _isDarkMode = false;
  bool _showFirstImage = true;

  // Variables for the image fade animation.
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // Image links.
  final String _image1Url =
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR155bGwnYNr4o2Oc0fsBg1WhS4_B_vfb0EXA&s';
  final String _image2Url =
      'https://external-preview.redd.it/nZJLXCodPQ9dvh-vIYYG5gip3hIx7bKeYaSxQWDQV1I.jpg?auto=webp&s=a5ecf9a2db28847e3ea54602d9cb9b306ca2e3ef';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this, // Helps the animation run smoothly.
      duration: const Duration(milliseconds: 700),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is closed to save memory.
    _animationController.dispose();
    super.dispose();
  }

  // --- Methods to update state ---

  // Increases the counter by one.
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // Switches between the two images with a fade.
  void _toggleImage() {
    // Fade out, switch the image, then fade back in.
    _animationController.reverse().then((_) {
      setState(() {
        _showFirstImage = !_showFirstImage;
      });
      _animationController.forward();
    });
  }

  // Switches between light and dark mode.
  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Demo Web Page'),
          actions: [
            // Dark mode switch in the AppBar.
            const Icon(Icons.brightness_6_outlined),
            Switch(
              value: _isDarkMode,
              onChanged: (value) => _toggleTheme(),
              activeColor: Colors.amber,
            ),
          ],
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // --- Counter ---
                const Text(
                  'You have pushed the button this many times:',
                ),
                Text(
                  '$_counter',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: const Icon(Icons.add),
                  label: const Text('Increment'),
                  onPressed: _incrementCounter,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
                const SizedBox(height: 40),

                // --- Image Switcher ---
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: Image.network(
                      _showFirstImage ? _image1Url : _image2Url,
                      key: ValueKey(_showFirstImage),
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          height: 200,
                          alignment: Alignment.center,
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: const Icon(Icons.sync),
                  label: const Text('Toggle Image'),
                  onPressed: _toggleImage,
                   style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}