import 'package:equatable/equatable.dart';

abstract class SignoutState extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class SignOutInitial extends SignoutState{
 @override
  // TODO: implement props
  List<Object?> get props => [];

}
class SignOutLoading extends SignoutState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class SignOutSuccess extends SignoutState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class SignOutError extends SignoutState{
  final String message;
  SignOutError({required this.message});
  @override
  // TODO: implement props
  List<Object?> get props => [message];
}