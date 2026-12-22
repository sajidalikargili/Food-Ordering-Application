import 'package:code/features/profile/data/bloc/profile_event.dart';
import 'package:code/features/profile/data/bloc/profile_state.dart';
import 'package:code/features/profile/data/service/profile_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBloc extends Bloc<ProfileEvent,ProfileState> {
 final ProfileService profileService;
  ProfileBloc({required this.profileService}) : super(ProfileInitial()){
 on<GetProfileEvent>(_getProfile);
 on<AddProfileImageEvent>(_addProfile);
  }
  void _getProfile(GetProfileEvent event,Emitter<ProfileState> emit) async{
     try{
     emit(ProfileLoading());
     final user= await profileService.getUserProfile();
      emit(ProfileLoaded(user: user));
     }catch(e){
         emit(ProfileErorr(message: e.toString()));
     }
  }
  void _addProfile(AddProfileImageEvent event,Emitter<ProfileState> emit) async{
      try{
         await profileService.updateProfileImage(event.imageUrl) ;
         final user= await profileService.getUserProfile();
         emit(ProfileLoaded(user: user));
      }catch(e){
        emit(ProfileErorr(message: e.toString()));
      }
  }
}