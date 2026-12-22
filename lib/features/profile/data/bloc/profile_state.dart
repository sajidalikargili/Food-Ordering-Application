import 'package:code/features/profile/data/model/user_model.dart';
import 'package:equatable/equatable.dart';

abstract class ProfileState extends Equatable{
}
class ProfileInitial extends ProfileState{
  @override
  List<Object?> get props => [];
}

class ProfileLoading extends ProfileState{
  @override
  List<Object?> get props => [];
}

class ProfileLoaded extends ProfileState{
  final UserModel user;
  ProfileLoaded({required this.user});
  @override
  List<Object?> get props => [user];
}
class ProfileErorr extends ProfileState{
  final String message;
  ProfileErorr({required this.message});
  @override
  List<Object?> get props => [];
}