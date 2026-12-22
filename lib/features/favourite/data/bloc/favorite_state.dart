import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:code/features/product/data/model/product_model.dart';
import 'package:equatable/equatable.dart';
class FavoriteState extends Equatable {
 const FavoriteState();
  @override
  List<Object?> get props =>[];
}
class InitialFavoriteState extends FavoriteState{
     const InitialFavoriteState();
}
class  LoadingFavoriteState extends FavoriteState{
  const LoadingFavoriteState();
}

class LoadedFavoriteState extends FavoriteState{
  final List<ProductModel> favouriteList;
  final List<String> favouriteIds;
 const LoadedFavoriteState({required this.favouriteList,required this.favouriteIds});
  @override
  List<Object?> get props => [favouriteList,favouriteIds];
}

class ErrorFavoriteState extends FavoriteState{
  final String messageError;
  ErrorFavoriteState({required this.messageError});
  @override
  List<Object?> get props => [messageError];

}