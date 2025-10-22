abstract class AppValidator {
  static String? emailValidator(String? email) {
    if(email == null || email.isEmpty) {
      return 'This field can not be empty';
    }
    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(email)) {
      return 'Invalid email adderss';
    }
    return null;
  }

    static String? phoneValidator(String? phone) {
    if(phone == null || phone.isEmpty) {
      return 'This field can not be empty';
    }
   
    if (phone.length < 11) {
      return 'Invalid phone adderss';
    }
    return null;
  }

    static String? nameValidator(String? name) {
    if(name == null || name.isEmpty) {
      return 'This field can not be empty';
    }
    return null;
  }
}