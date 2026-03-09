import 'package:equatable/equatable.dart';

/// {@template user}
/// User model for database storage.
/// {@endtemplate}

class User extends Equatable {
  /// {@macro user}
  const User({
    required this.id,
    required this.email,
    required this.username,
    required this.imageUrl,
  });

  /// The user's unique identifier.
  final String id;

  /// The user's email address.
  final String email;

  /// The user's display name.
  final String username;

  /// The user's photo URL.
  final String? imageUrl;

  /// Empty user which represents an uninitialized User.
  static const User empty = User(
    id: '',
    email: '',
    username: '',
    imageUrl: null,
  );

  @override
  List<Object?> get props => [id, email, username, imageUrl];
}
