class Validators {
  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer votre email';
    }
    
    final emailRegex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
      caseSensitive: false,
    );
    
    if (!emailRegex.hasMatch(value)) {
      return 'Veuillez entrer un email valide';
    }
    
    if (value.length > AppConstants.maxEmailLength) {
      return 'L\'email ne doit pas dépasser ${AppConstants.maxEmailLength} caractères';
    }
    
    return null;
  }

  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer un mot de passe';
    }
    
    if (value.length < AppConstants.minPasswordLength) {
      return 'Le mot de passe doit contenir au moins ${AppConstants.minPasswordLength} caractères';
    }
    
    // Check for at least one uppercase letter
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Le mot de passe doit contenir au moins une majuscule';
    }
    
    // Check for at least one number
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Le mot de passe doit contenir au moins un chiffre';
    }
    
    return null;
  }

  // Confirm password validation
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Veuillez confirmer votre mot de passe';
    }
    
    if (value != password) {
      return 'Les mots de passe ne correspondent pas';
    }
    
    return null;
  }

  // Name validation
  static String? validateName(String? value, {String fieldName = 'ce champ'}) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer $fieldName';
    }
    
    if (value.length < 2) {
      return '$fieldName doit contenir au moins 2 caractères';
    }
    
    if (value.length > AppConstants.maxNameLength) {
      return '$fieldName ne doit pas dépasser ${AppConstants.maxNameLength} caractères';
    }
    
    // Check for valid characters (letters, spaces, hyphens, apostrophes)
    final nameRegex = RegExp(r'^[a-zA-ZÀ-ÿ\s\-\']+$');
    if (!nameRegex.hasMatch(value)) {
      return '$fieldName contient des caractères invalides';
    }
    
    return null;
  }

  // Required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer $fieldName';
    }
    
    if (value.trim().isEmpty) {
      return 'Veuillez entrer $fieldName';
    }
    
    return null;
  }

  // Phone number validation
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Phone is optional
    }
    
    // French phone number format
    final phoneRegex = RegExp(r'^(\+33|0)[1-9](\d{2}){4}$');
    if (!phoneRegex.hasMatch(value.replaceAll(' ', ''))) {
      return 'Veuillez entrer un numéro de téléphone valide';
    }
    
    return null;
  }

  // Number validation
  static String? validateNumber(String? value, {String fieldName = 'ce champ'}) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer $fieldName';
    }
    
    final number = double.tryParse(value);
    if (number == null) {
      return 'Veuillez entrer un nombre valide';
    }
    
    return null;
  }

  // Positive number validation
  static String? validatePositiveNumber(String? value, {String fieldName = 'ce champ'}) {
    final error = validateNumber(value, fieldName: fieldName);
    if (error != null) return error;
    
    final number = double.parse(value!);
    if (number <= 0) {
      return '$fieldName doit être supérieur à 0';
    }
    
    return null;
  }

  // Range validation
  static String? validateRange(String? value, double min, double max, {String fieldName = 'ce champ'}) {
    final error = validateNumber(value, fieldName: fieldName);
    if (error != null) return error;
    
    final number = double.parse(value!);
    if (number < min || number > max) {
      return '$fieldName doit être entre $min et $max';
    }
    
    return null;
  }

  // Date validation
  static String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez sélectionner une date';
    }
    
    try {
      DateTime.parse(value);
      return null;
    } catch (e) {
      return 'Veuillez entrer une date valide';
    }
  }

  // Future date validation
  static String? validateFutureDate(String? value) {
    final error = validateDate(value);
    if (error != null) return error;
    
    final date = DateTime.parse(value!);
    if (date.isBefore(DateTime.now())) {
      return 'La date doit être dans le futur';
    }
    
    return null;
  }

  // Description validation
  static String? validateDescription(String? value, {String fieldName = 'la description'}) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer $fieldName';
    }
    
    if (value.length < 10) {
      return '$fieldName doit contenir au moins 10 caractères';
    }
    
    if (value.length > 1000) {
      return '$fieldName ne doit pas dépasser 1000 caractères';
    }
    
    return null;
  }

  // Form validator for multiple fields
  static String? validateForm(Map<String, String> fields) {
    for (final entry in fields.entries) {
      final error = validateRequired(entry.value, entry.key);
      if (error != null) return error;
    }
    return null;
  }
}