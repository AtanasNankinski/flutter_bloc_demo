import 'package:equatable/equatable.dart';

part 'error_strings.dart';

class AppError extends Equatable {
  final String title;
  final String description;

  const AppError(this.title, this.description);
  
  @override
  List<Object?> get props => [title, description];
  
  factory AppError.fromException(Object error) {
    final exception = DemoAppException.generate(error);

    return AppError(
      exception.getTitle(exception as ExceptionDataMixin) ?? "",
      exception.getDescription(exception as ExceptionDataMixin) ?? "",
    );
  }
}

class DemoAppException implements Exception {
  DemoAppException();

  static DemoAppException generate(dynamic error) {
    if(error is DemoAppException) {
      return error;
    }

    return DefaultException();
  }

  String? getTitle(ExceptionDataMixin exceptionData) {
    return exceptionData.title();
  }

  String? getDescription(ExceptionDataMixin exceptionData) {
    return exceptionData.description();
  }
}

mixin ExceptionDataMixin {
  String? title();

  String? description();
}

final class DefaultException extends DemoAppException with ExceptionDataMixin {
  DefaultException();
  
  @override
  String? title() => ErrorStrings.defaultErrorTitle;
  
  @override
  String? description() => ErrorStrings.defaultErrorDesc;

  @override
  String toString() {
    return ErrorStrings.testErrorTitle;
  }
}

final class TestException extends DemoAppException with ExceptionDataMixin {
  TestException();
  
  @override
  String? title() => ErrorStrings.testErrorTitle;
  
  @override
  String? description() => ErrorStrings.testErrorDesc;

  @override
  String toString() {
    return ErrorStrings.testErrorTitle;
  }
}

final class InvalidCredentialsException extends DemoAppException with ExceptionDataMixin {
  InvalidCredentialsException();
  
  @override
  String? title() => ErrorStrings.credentialsErrorTitle;

  @override
  String? description() => ErrorStrings.credentialsErrorDesc;

  @override
  String toString() {
    return ErrorStrings.testErrorTitle;
  }
}