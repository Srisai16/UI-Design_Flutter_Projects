import 'package:flutter/material.dart';

// 7.b) Implement form validation and error handling.

class Exp7bFormValidation extends StatefulWidget {
  const Exp7bFormValidation({super.key});

  @override
  State<Exp7bFormValidation> createState() => _Exp7bFormValidationState();
}

class _Exp7bFormValidationState extends State<Exp7bFormValidation> {
  // 7.b) A GlobalKey is needed to identify and manage the Form's state.
  final _formKey = GlobalKey<FormState>();

  // Controllers to retrieve the text
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _agreeToTerms = false;
  String _selectedRole = 'User';
  bool _obscurePassword = true;
  bool _formSubmittedSuccessfully = false;

  void _submitForm() {
    setState(() {
      _formSubmittedSuccessfully = false;
    });

    // 7.b) This triggers all the 'validator' functions in the form.
    // .validate() returns true if all validators pass.
    if (_formKey.currentState!.validate()) {
      // If all validators pass, show a success message.
      setState(() {
        _formSubmittedSuccessfully = true;
      });

      // In a real app, you'd now send data to an API or database
      // e.g., authService.signUp(_emailController.text, ...);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Form Submitted! Email: ${_emailController.text}'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      // If validation fails, show an error message.
      setState(() {
        _formSubmittedSuccessfully = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please correct the errors in the form.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    // Clean up controllers when the widget is removed
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("7b. Form Validation"),
        backgroundColor: Colors.blue.shade900,
      ),
      body: SingleChildScrollView(
        // 7.b) The Form widget must have a 'key' to be validated
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- Name Field ---
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    hintText: 'Ex: Rahul',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  // 7.b) Validation logic
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your name.';
                    }
                    if (value.trim().length < 2) {
                      return 'Name must be at least 2 characters long.';
                    }
                    return null; // Return null if valid
                  },
                ),
                const SizedBox(height: 16),

                // --- Email Field ---
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email Address',
                    hintText: 'you@example.com',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  // 7.b) Validation logic
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email.';
                    }
                    // Simple regex for email validation
                    if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                      return 'Please enter a valid email address.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // --- Password Field ---
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  // 7.b) Validation logic
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a password.';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // --- Dropdown Field (often doesn't need validation if a default is set) ---
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  decoration: const InputDecoration(
                    labelText: 'Select Role',
                    prefixIcon: Icon(Icons.work),
                    border: OutlineInputBorder(),
                  ),
                  items: ['User', 'Admin', 'Guest']
                      .map(
                        (role) =>
                            DropdownMenuItem(value: role, child: Text(role)),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedRole = value!;
                    });
                  },
                ),
                const SizedBox(height: 16),

                // 7.b) --- Checkbox Field (wrapped in FormField for validation) ---
                FormField<bool>(
                  builder: (state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CheckboxListTile(
                          title: const Text('I agree to the Terms of Service'),
                          value: _agreeToTerms,
                          onChanged: (value) {
                            setState(() {
                              _agreeToTerms = value!;
                              // Manually trigger validation for this field
                              state.didChange(value);
                            });
                          },
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding: EdgeInsets.zero,
                          // 7.b) Show error color on the checkbox
                          activeColor: state.hasError
                              ? Colors.red
                              : Colors.blue,
                        ),
                        // 7.b) Display validation error text
                        if (state.hasError)
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 12.0,
                              top: 4.0,
                            ),
                            child: Text(
                              state.errorText!,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                                fontSize: 12,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                  // 7.b) Validation logic for the checkbox
                  validator: (value) {
                    if (!_agreeToTerms) {
                      return 'You must agree to the terms.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // --- Submit Button ---
                ElevatedButton.icon(
                  // 7.b) This now calls the _submitForm method
                  onPressed: _submitForm,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Validate & Submit'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // --- Success Animation ---
                AnimatedOpacity(
                  opacity: _formSubmittedSuccessfully ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.green.shade300,
                          size: 50,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Form Validated Successfully!',
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
