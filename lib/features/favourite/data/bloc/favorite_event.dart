import 'package:equatable/equatable.dart';

class FavoriteEvent extends Equatable {
  const FavoriteEvent();
@override
  List<Object?> get props => [];
}
class AddFavoriteEvent extends FavoriteEvent{
    final String productId;
   const AddFavoriteEvent({required this.productId});
  @override
  List<Object?> get props => [productId];
}
class RemoveFavoriteEvent extends FavoriteEvent{
  final String productId;
 const RemoveFavoriteEvent({required this.productId});
 @override
  List<Object?> get props => [productId];
}
class LoadFavoriteEvent extends FavoriteEvent{

 const LoadFavoriteEvent();
}
