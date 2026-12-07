import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const StudentEntryApp());
}

class StudentEntryApp extends StatelessWidget {
  const StudentEntryApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF2457C5);

    return MaterialApp(
      title: 'Student Registration',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          primary: primaryColor,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        fontFamily: 'Roboto',
      ),
      home: const StudentEntryPage(),
    );
  }
}

class StudentEntryPage extends StatefulWidget {
  const StudentEntryPage({super.key});

  @override
  State<StudentEntryPage> createState() => _StudentEntryPageState();
}

class _StudentEntryPageState extends State<StudentEntryPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _studentIdController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  static const _programs = [
    'Computer Science',
    'Information Technology',
    'Business Administration',
    'Engineering',
    'Education',
    'Nursing',
  ];
  static const _yearLevels = ['1st year', '2nd year', '3rd year', '4th year'];

  String? _selectedProgram;
  String? _selectedYear;

  @override
  void dispose() {
    _fullNameController.dispose();
    _studentIdController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Student details submitted successfully.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  String? _requiredText(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter the student $label';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final requiredError = _requiredText(value, 'email');
    if (requiredError != null) return requiredError;

    final email = value!.trim();
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    final requiredError = _requiredText(value, 'phone number');
    if (requiredError != null) return requiredError;

    final digits = value!.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7 || digits.length > 15) {
      return 'Enter a phone number with 7 to 15 digits';
    }
    return null;
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    String? hint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, size: 20),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDCE2EC)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDCE2EC)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF2457C5), width: 1.5),
      ),
      errorMaxLines: 2,
    );
  }

  Widget _textField({
    required Key key,
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    String? hint,
  }) {
    return TextFormField(
      key: key,
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: keyboardType == TextInputType.emailAddress
          ? TextCapitalization.none
          : TextCapitalization.words,
      decoration: _inputDecoration(label: label, icon: icon, hint: hint),
      validator: validator,
    );
  }

  Widget _fieldPair(Widget first, Widget second) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 560) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: first),
              const SizedBox(width: 16),
              Expanded(child: second),
            ],
          );
        }
        return Column(children: [first, const SizedBox(height: 16), second]);
      },
    );
  }

  Widget _sectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1D2939),
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Color(0xFF667085), fontSize: 13),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 32, 20, 40),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE7EEFF),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          color: Color(0xFF2457C5),
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'STUDENT SERVICES',
                            style: TextStyle(
                              color: Color(0xFF2457C5),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Student registration',
                            style: TextStyle(
                              color: Color(0xFF1D2939),
                              fontSize: 23,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Add a student by completing the details below.',
                    style: TextStyle(color: Color(0xFF667085), fontSize: 14),
                  ),
                  const SizedBox(height: 26),
                  Card(
                    margin: EdgeInsets.zero,
                    color: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: Color(0xFFE8ECF2)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _sectionTitle(
                              'Personal information',
                              'Enter the student’s contact and identification details.',
                            ),
                            _fieldPair(
                              _textField(
                                key: const Key('fullNameField'),
                                label: 'Full name',
                                icon: Icons.person_outline_rounded,
                                controller: _fullNameController,
                                validator: (value) =>
                                    _requiredText(value, 'full name'),
                                hint: 'e.g. Alex Morgan',
                              ),
                              _textField(
                                key: const Key('studentIdField'),
                                label: 'Student ID',
                                icon: Icons.badge_outlined,
                                controller: _studentIdController,
                                validator: (value) =>
                                    _requiredText(value, 'ID'),
                                hint: 'e.g. 2026-00124',
                              ),
                            ),
                            const SizedBox(height: 16),
                            _fieldPair(
                              _textField(
                                key: const Key('emailField'),
                                label: 'Email address',
                                icon: Icons.mail_outline_rounded,
                                controller: _emailController,
                                validator: _validateEmail,
                                keyboardType: TextInputType.emailAddress,
                                hint: 'student@example.com',
                              ),
                              _textField(
                                key: const Key('phoneField'),
                                label: 'Phone number',
                                icon: Icons.phone_outlined,
                                controller: _phoneController,
                                validator: _validatePhone,
                                keyboardType: TextInputType.phone,
                                hint: 'Include country code if needed',
                              ),
                            ),
                            const SizedBox(height: 28),
                            _sectionTitle(
                              'Academic information',
                              'Choose the student’s program and current year level.',
                            ),
                            _fieldPair(
                              DropdownButtonFormField<String>(
                                key: const Key('programField'),
                                initialValue: _selectedProgram,
                                decoration: _inputDecoration(
                                  label: 'Program',
                                  icon: Icons.menu_book_outlined,
                                ),
                                isExpanded: true,
                                hint: const Text('Choose a program'),
                                items: _programs
                                    .map(
                                      (program) => DropdownMenuItem(
                                        value: program,
                                        child: Text(program),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (value) {
                                  setState(() => _selectedProgram = value);
                                },
                                validator: (value) =>
                                    value == null ? 'Select a program' : null,
                              ),
                              DropdownButtonFormField<String>(
                                key: const Key('yearField'),
                                initialValue: _selectedYear,
                                decoration: _inputDecoration(
                                  label: 'Year level',
                                  icon: Icons.calendar_today_outlined,
                                ),
                                isExpanded: true,
                                hint: const Text('Choose a year'),
                                items: _yearLevels
                                    .map(
                                      (year) => DropdownMenuItem(
                                        value: year,
                                        child: Text(year),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (value) {
                                  setState(() => _selectedYear = value);
                                },
                                validator: (value) => value == null
                                    ? 'Select a year level'
                                    : null,
                              ),
                            ),
                            const SizedBox(height: 28),
                            SizedBox(
                              height: 52,
                              child: FilledButton.icon(
                                key: const Key('submitButton'),
                                onPressed: _submitForm,
                                icon: const Icon(Icons.person_add_alt_1),
                                label: const Text(
                                  'Register student',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                style: FilledButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'All fields are required. Student information is only submitted in this app session.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF667085),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
