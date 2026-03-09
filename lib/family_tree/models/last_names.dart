import 'package:formz/formz.dart';

enum LastNamesValidationError { invalid }

class LastNames extends FormzInput<String, LastNamesValidationError> {
  const LastNames.pure() : super.pure('');
  const LastNames.dirty([String value = '']) : super.dirty(value);

  @override
  LastNamesValidationError? validator(String value) {
    return (value.isNotEmpty) ? null : LastNamesValidationError.invalid;
  }
}
