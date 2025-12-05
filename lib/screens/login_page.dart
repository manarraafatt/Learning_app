import 'package:flutter/material.dart';
import 'package:learning_app/screens/home_page.dart';

class LoginPage extends StatefulWidget {
   const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

    Color primaryColor = Color(0xFF6C63FF);
   Color accentColor = Color(0xFF00C2A8);
   Color bgTop = Color(0xFFEEF2FF);
   Color bgBottom = Color(0xFFF6F9FF);
  // animation button 
  late final AnimationController _animController;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration:  Duration(milliseconds: 140),
      lowerBound: 0.0,
      upperBound: 0.05,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

    // check email and password
  void _tryLogin() {
    String email = _emailController.text.trim();
    String pass = _passwordController.text.trim();

    if (email.isEmpty) {
      _showMessage("Please, Enter Your Email");
      return;
    }

    //check if email has '@'
    if (!email.contains('@') || !email.contains('.')) {
      _showMessage("The Email You Enter Is Wrong, Write It Like 'name@example.com'.");
      return;
    }

    if (pass.isEmpty) {
      _showMessage("Please, Enter Your Password");
      return;
    }

    // go to home page
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) =>  Homepage()),
    );
  }

  // animation button
  void _onTapDown(_) => _animController.forward();
  void _onTapUp(_) => _animController.reverse();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // background gradient soft
      body: Container(
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            colors: [bgTop, bgBottom],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding:  EdgeInsets.symmetric(horizontal: 24, vertical: 36),
            child: Column(
              children: [
                 SizedBox(height: 20),
                // small icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding:  EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient:  LinearGradient(
                          colors: [Colors.blue, Colors.purple],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromARGB(64, 108, 99, 255),
                            blurRadius: 12,
                            offset:  Offset(0, 6),
                          ),
                        ],
                      ),
                      child:  Icon(
                        Icons.flutter_dash,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ],
                ),
                 SizedBox(height: 26),

                // card of form
                Container(
                  width: double.infinity,
                  padding:  EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromARGB(10, 0, 0, 0),
                        blurRadius: 18,
                        offset:  Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                       Text(
                        'Welcome',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.left,
                      ),
                       SizedBox(height: 6),
                      Text(
                        'Login Your Accont',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                       SizedBox(height: 20),

                      // Email field
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon:  Icon(Icons.email_outlined),
                          filled: true,
                          fillColor:  Color(0xFFF7F9FF),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                       SizedBox(height: 14),

                        // password field
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon:  Icon(Icons.lock_outline),
                          filled: true,
                          fillColor:  Color(0xFFF7F9FF),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword ? Icons.visibility_off : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                      ),

                       SizedBox(height: 20),

                        // login button
                      GestureDetector(
                        onTapDown: _onTapDown,
                        onTapUp: _onTapUp,
                        onTapCancel: () => _animController.reverse(),
                        onTap: _tryLogin,
                        child: AnimatedBuilder(
                          animation: _animController,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: _scaleAnim.value,
                              child: child,
                            );
                          },
                          child: Container(
                            height: 52,
                            decoration: BoxDecoration(
                              gradient:  LinearGradient(
                                colors: [primaryColor, accentColor],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Color.fromARGB(77, 108, 99, 255),
                                  blurRadius: 12,
                                  offset:  Offset(0, 8),
                                ),
                              ],
                            ),
                            child:  Center(
                              child: Text(
                                'Login',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                       SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {

                            },
                            child:  Text('Forgot password?'),
                          ),
                          TextButton(
                            onPressed: () {

                            },
                            child:  Text('Sign up'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                 SizedBox(height: 18),

                // Footer 
                 Text(
                  'By continuing you accept our Terms & Privacy',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}