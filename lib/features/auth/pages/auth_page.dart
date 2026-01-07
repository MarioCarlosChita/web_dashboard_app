import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final GlobalKey<ShadFormState> _formKey = GlobalKey<ShadFormState>();

  final TextEditingController _userController = .new();
  final TextEditingController _passwordController = .new();

  bool _obscureText = false;

  @override
  Widget build(BuildContext context) {

    return ShadResponsiveBuilder(
      builder: (_, breakpoint) {
        final sm = breakpoint>=ShadTheme.of(context).breakpoints.sm;

         return Scaffold(
           body: Center(
             child: ShadForm(
               key: _formKey,
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.center,
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   ConstrainedBox(
                     constraints: const BoxConstraints(maxWidth: 320),
                     child: ShadInput(
                       placeholder: Text('Email'),
                       keyboardType: TextInputType.emailAddress,
                       controller: _userController,
                       decoration: ShadDecoration(

                       ),
                     ),
                   ),
                   const SizedBox(height: 16),
                   ConstrainedBox(
                     constraints: const BoxConstraints(maxWidth: 320),
                     child: ShadInput(
                       placeholder: const Text('Password'),
                       keyboardType: TextInputType.text,
                       controller: _passwordController,
                       obscureText: _obscureText,
                       leading: const Padding(
                         padding: EdgeInsets.all(4.0),
                         child: Icon(LucideIcons.lock),
                       ),
                       trailing: ShadButton(
                         width: 24,
                         height: 24,
                         padding: EdgeInsets.zero,
                         child: Icon(
                           _obscureText ? LucideIcons.eyeOff : LucideIcons.eye,
                         ),
                         onPressed: () {
                           setState(() => _obscureText = !_obscureText);
                         },
                       ),
                     ),
                   ),
                   const SizedBox(height: 16),
                   ShadButton(child: const Text("Submit")),
                 ],
               ),
             ),
           ),
         ) ;
      },
    );
  }

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
