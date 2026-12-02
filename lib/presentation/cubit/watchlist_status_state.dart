import 'package:equatable/equatable.dart';

class WatchlistStatusState extends Equatable {
  const WatchlistStatusState({
    this.isAdded = false,
    this.message = '',
    this.isFailure = false,
  });

  final bool isAdded;

  // Empty unless an add or remove just finished, so the page knows when to
  // show feedback.
  final String message;
  final bool isFailure;

  @override
  List<Object> get props => [isAdded, message, isFailure];
}
