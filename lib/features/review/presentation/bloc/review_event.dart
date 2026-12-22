import 'package:equatable/equatable.dart';

abstract class ReviewEvent extends  Equatable{
   const ReviewEvent();
  @override
  List<Object?> get props => [];
}
class AddReviewEvent extends ReviewEvent{
  final String userId;
  final String productId;
  final String productName;
  final double rating;
  final String comment;
  AddReviewEvent({
    required this.userId,
    required this.productId,
    required this.productName,
    required this.rating,
    required this.comment
});

}
