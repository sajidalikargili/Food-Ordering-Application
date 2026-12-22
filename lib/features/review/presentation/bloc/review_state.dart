import 'package:equatable/equatable.dart';
abstract class ReviewState extends Equatable {
  const ReviewState();
  @override
  List<Object?> get props => [];
}
class InitialReviewState extends ReviewState{
  const InitialReviewState();
}
class LoadingReviewState extends ReviewState{
  const LoadingReviewState();
}
class SuccessReviewState extends ReviewState{
  const SuccessReviewState();
}
class ReviewErrorState extends ReviewState{
  final String messag;
  ReviewErrorState({required this.messag});

}