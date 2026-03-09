/// Custom FormzStatus enum to replace the one from formz package
enum FormzStatus {
  pure,
  valid,
  invalid,
  submissionInProgress,
  submissionSuccess,
  submissionFailure,
}

extension FormzStatusExtension on FormzStatus {
  bool get isPure => this == FormzStatus.pure;
  bool get isValid =>
      this == FormzStatus.valid || this == FormzStatus.submissionSuccess;
  bool get isInvalid => this == FormzStatus.invalid;
  bool get isSubmissionInProgress => this == FormzStatus.submissionInProgress;
  bool get isSubmissionSuccess => this == FormzStatus.submissionSuccess;
  bool get isSubmissionFailure => this == FormzStatus.submissionFailure;
  bool get isValidated => isValid;
}
