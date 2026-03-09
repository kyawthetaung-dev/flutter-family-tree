import 'package:formz/formz.dart';

enum FirstNamesValidationError { invalid }

class FirstNames extends FormzInput<String, FirstNamesValidationError> {
  const FirstNames.pure() : super.pure('');
  const FirstNames.dirty([String value = '']) : super.dirty(value);

  @override
  FirstNamesValidationError? validator(String value) {
    return (value.isNotEmpty) ? null : FirstNamesValidationError.invalid;
  }
}
