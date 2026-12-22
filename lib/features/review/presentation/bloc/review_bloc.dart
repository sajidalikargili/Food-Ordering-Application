import 'package:code/features/favourite/data/bloc/favorite_state.dart';
import 'package:code/features/review/data/service/review_service.dart';
import 'package:code/features/review/presentation/bloc/review_event.dart';
import 'package:code/features/review/presentation/bloc/review_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewBloc extends Bloc<ReviewEvent,ReviewState> {
  ReviewService reviewService;
 ReviewBloc({required this.reviewService}) :super(InitialReviewState()){
   on<AddReviewEvent>((event,emit)async{
      emit(LoadingReviewState());
    try{
       await reviewService.addReview(userId: event.userId, productId: event.productId, productName: event.productName, rating: event.rating, comment: event.comment);
       emit(SuccessReviewState());
    }catch(e){
       emit(ReviewErrorState(messag: e.toString()));
    }
   });
 }
}