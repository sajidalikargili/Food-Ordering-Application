import 'package:code/features/auth/bloc/signout_event.dart';
import 'package:code/features/auth/bloc/signout_state.dart';
import 'package:code/features/auth/service/AuthService.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignoutBloc extends Bloc<SignOutEvent,SignoutState> {
   Authservice authservice;
     SignoutBloc({required this.authservice}):super(SignOutInitial()){
       on<SignOut>(_signout);
     }
     Future<void> _signout(SignOut event,Emitter<SignoutState> emit) async{
       emit(SignOutLoading());
       try{
           authservice.signOut();
          emit(SignOutSuccess());
        }catch(e){
          emit(SignOutError(message: e.toString()));
        }
     }
}