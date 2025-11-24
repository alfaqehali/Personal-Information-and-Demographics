import 'package:complete_form_app/core/constants/country_constants.dart';
import 'package:complete_form_app/features/complete_form/domain/models/form_data_model.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/form_constants.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/section_title.dart';
import '../../domain/models/form_data_model.dart';

class CompleteFormScreen extends StatefulWidget {
  const CompleteFormScreen({super.key});

  @override
  State<CompleteFormScreen> createState() => _CompleteFormScreenState();
}

class _CompleteFormScreenState extends State<CompleteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  FormDataModel _formData = const FormDataModel(
    fullName: '',
    email: '',
    password: '',
  );

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _ageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _nameController.text = _formData.fullName;
    _emailController.text = _formData.email;
    _passwordController.text = _formData.password;
    _phoneController.text = _formData.phone ?? '';
    _ageController.text = _formData.age ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppConstants.appName),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Personal Info'),
              Tab(text: 'Preferences'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPersonalInfoTab(),
            _buildPreferencesTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildPersonalInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(title: AppConstants.personalInfo),
            
            CustomTextField(
              controller: _nameController,
              label: FormConstants.fullName,
              hint: FormConstants.enterName,
              isRequired: true,
              onChanged: (value) => _updateFormData(fullName: value),
            ),
            
            CustomTextField(
              controller: _emailController,
              label: FormConstants.email,
              hint: FormConstants.enterEmail,
              isRequired: true,
              keyboardType: TextInputType.emailAddress,
              onChanged: (value) => _updateFormData(email: value),
            ),
            
            CustomTextField(
              controller: _passwordController,
              label: FormConstants.password,
              hint: FormConstants.enterPassword,
              isRequired: true,
              isPassword: true,
              onChanged: (value) => _updateFormData(password: value),
            ),
            
            CustomTextField(
              controller: _phoneController,
              label: FormConstants.phone,
              hint: FormConstants.phone,
              keyboardType: TextInputType.phone,
              onChanged: (value) => _updateFormData(phone: value),
            ),
            
            CustomTextField(
              controller: _ageController,
              label: FormConstants.age,
              hint: FormConstants.age,
              keyboardType: TextInputType.number,
              onChanged: (value) => _updateFormData(age: value),
            ),
            
            const SizedBox(height: 24),
            
            SectionTitle(title: AppConstants.demographics),
            
            _buildGenderDropdown(),
            const SizedBox(height: 16),
            _buildCountryDropdown(),
            
            const SizedBox(height: 24),
            
            SectionTitle(title: AppConstants.dateAndTime),
            
            _buildDatePicker(),
            const SizedBox(height: 16),
            _buildTimePicker(),
          ],
        ),
      ),
    );
  }

  Widget _buildPreferencesTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title: AppConstants.ratingsPreferences),
          
          _buildSatisfactionRating(),
          const SizedBox(height: 24),
          _buildProgressLevel(),
          const SizedBox(height: 24),
          _buildBudgetRange(),
          
          const SizedBox(height: 32),
          
          SectionTitle(title: AppConstants.preferences),
          
          _buildNewsletterCheckbox(),
          _buildTermsCheckbox(),
          
          const SizedBox(height: 32),
          
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildGenderDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          FormConstants.gender,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _formData.gender,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: FormConstants.selectGender,
          ),
          items: const [
            DropdownMenuItem(value: 'Male', child: Text('Male')),
            DropdownMenuItem(value: 'Female', child: Text('Female')),
            DropdownMenuItem(value: 'Other', child: Text('Other')),
          ],
          onChanged: (value) => _updateFormData(gender: value),
        ),
      ],
    );
  }

  Widget _buildCountryDropdown() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        FormConstants.country,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      DropdownButtonFormField<String>(
        value: _formData.country,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          hintText: FormConstants.selectCountry,
        ),
        items: [
          const DropdownMenuItem(
            value: null,
            child: Text('Select your country'),
          ),
          ...CountryConstants.countries.map((country) {
            return DropdownMenuItem(
              value: country['code'],
              child: Text(country['name']!),
            );
          }).toList(),
        ],
        onChanged: (value) => _updateFormData(country: value),
      ),
    ],
  );
}

  Widget _buildDatePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          FormConstants.birthDate,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: _selectDate,
          child: Text(
            _formData.birthDate == null 
              ? FormConstants.selectBirthDate
              : 'Selected: ${_formData.birthDate!.toLocal()}'.split(' ')[0],
          ),
        ),
      ],
    );
  }

  Widget _buildTimePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          FormConstants.preferredTime,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: _selectTime,
          child: Text(
            _formData.preferredTime == null 
              ? FormConstants.selectPreferredTime
              : 'Selected: ${_formData.preferredTime!.format(context)}',
          ),
        ),
      ],
    );
  }

  Widget _buildSatisfactionRating() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${FormConstants.satisfactionRating}: ${_formData.satisfactionRating.toStringAsFixed(1)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Icon(Icons.star, color: Colors.amber),
          ],
        ),
        const SizedBox(height: 8),
        Slider(
          value: _formData.satisfactionRating,
          min: 0,
          max: 5,
          divisions: 10,
          label: _formData.satisfactionRating.toStringAsFixed(1),
          onChanged: (value) => _updateFormData(satisfactionRating: value),
        ),
      ],
    );
  }

  Widget _buildProgressLevel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${FormConstants.progressLevel}: ${_formData.progressLevel.round()}%',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Slider(
          value: _formData.progressLevel,
          min: 0,
          max: 100,
          divisions: 100,
          label: _formData.progressLevel.round().toString(),
          onChanged: (value) => _updateFormData(progressLevel: value),
        ),
        LinearProgressIndicator(
          value: _formData.progressLevel / 100,
          backgroundColor: Colors.grey[300],
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
        ),
      ],
    );
  }

  Widget _buildBudgetRange() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${FormConstants.budgetRange}: \$${_formData.budgetRange.start.round()} - \$${_formData.budgetRange.end.round()}',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        RangeSlider(
          values: _formData.budgetRange,
          min: 0,
          max: 100,
          divisions: 100,
          labels: RangeLabels(
            '\$${_formData.budgetRange.start.round()}',
            '\$${_formData.budgetRange.end.round()}',
          ),
          onChanged: (values) => _updateFormData(budgetRange: values),
        ),
      ],
    );
  }

  Widget _buildNewsletterCheckbox() {
    return CheckboxListTile(
      title: const Text(FormConstants.subscribeNewsletter),
      subtitle: const Text(FormConstants.receiveUpdates),
      value: _formData.subscribeNewsletter,
      onChanged: (value) => _updateFormData(subscribeNewsletter: value),
    );
  }

  Widget _buildTermsCheckbox() {
    return CheckboxListTile(
      title: const Text(FormConstants.agreeTerms),
      subtitle: const Text(FormConstants.mustAgree),
      value: _formData.agreeTerms,
      onChanged: (value) => _updateFormData(agreeTerms: value),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: _submitForm,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Submit Form'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton(
            onPressed: _resetForm,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Reset Form'),
          ),
        ),
      ],
    );
  }

  void _updateFormData({
    String? fullName,
    String? email,
    String? password,
    String? phone,
    String? age,
    String? gender,
    String? country,
    DateTime? birthDate,
    TimeOfDay? preferredTime,
    double? satisfactionRating,
    double? progressLevel,
    RangeValues? budgetRange,
    bool? subscribeNewsletter,
    bool? agreeTerms,
  }) {
    setState(() {
      _formData = _formData.copyWith(
        fullName: fullName,
        email: email,
        password: password,
        phone: phone,
        age: age,
        gender: gender,
        country: country,
        birthDate: birthDate,
        preferredTime: preferredTime,
        satisfactionRating: satisfactionRating,
        progressLevel: progressLevel,
        budgetRange: budgetRange,
        subscribeNewsletter: subscribeNewsletter,
        agreeTerms: agreeTerms,
      );
    });
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      _updateFormData(birthDate: picked);
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      _updateFormData(preferredTime: picked);
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      if (!_formData.agreeTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppConstants.mustAgreeToTerms)),
        );
        return;
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.formSubmitted)),
      );
      
      _printFormData();
    }
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    setState(() {
      _formData = const FormDataModel(
        fullName: '',
        email: '',
        password: '',
        satisfactionRating: 3.0,
        progressLevel: 50.0,
        budgetRange: RangeValues(20, 80),
      );
    });
    _initializeControllers();
  }

  void _printFormData() {
    print('Form Data:');
    print('Name: ${_formData.fullName}');
    print('Email: ${_formData.email}');
    print('Gender: ${_formData.gender}');
    print('Country: ${_formData.country}');
    print('Satisfaction: ${_formData.satisfactionRating}');
    print('Progress: ${_formData.progressLevel}');
    print('Budget: \$${_formData.budgetRange.start} - \$${_formData.budgetRange.end}');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    super.dispose();
  }
}