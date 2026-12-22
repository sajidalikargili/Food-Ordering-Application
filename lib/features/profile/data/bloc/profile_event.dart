import 'package:code/features/profile/data/model/user_model.dart';
import 'package:equatable/equatable.dart';
abstract class ProfileEvent extends Equatable{
 ProfileEvent();
  @override
  List<Object?> get props => [];
}
class GetProfileEvent extends  ProfileEvent{

   @override
  List<Object?> get props => [];
}
class AddProfileImageEvent extends ProfileEvent{
final String imageUrl;
AddProfileImageEvent({required this.imageUrl});
}