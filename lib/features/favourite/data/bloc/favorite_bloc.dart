import 'package:code/features/favourite/data/bloc/favorite_event.dart';
import 'package:code/features/favourite/data/bloc/favorite_state.dart';
import 'package:code/features/favourite/data/service/favourite_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteBloc extends Bloc<FavoriteEvent,FavoriteState> {
   FavouriteService favouriteService;
    FavoriteBloc({required this.favouriteService}):super(InitialFavoriteState()){
      on<AddFavoriteEvent>(_addFavorite);
      on<RemoveFavoriteEvent>(_removeFavorite);
      on<LoadFavoriteEvent>(_loadFavorite);
     }
     Future<void> _addFavorite(AddFavoriteEvent event,Emitter<FavoriteState> emit) async{
        try{
          await favouriteService.addFavourite(event.productId);
        }catch(e){
          emit(ErrorFavoriteState(messageError: e.toString()));
        }
     }
    Future<void> _removeFavorite(RemoveFavoriteEvent event,Emitter<FavoriteState> emit) async{
         try{
           await favouriteService.removeFavourite(event.productId);
         }catch(e){
          emit(ErrorFavoriteState(messageError: e.toString()));
         }
    }
    Future<void> _loadFavorite(LoadFavoriteEvent event,Emitter<FavoriteState> emit) async{
      emit(LoadingFavoriteState());
      try{
       final favoriteStream = favouriteService
           .getFavouriteIds()
           .asyncMap((ids) async {
         final products =
         await favouriteService.getFavouriteProducts(ids);

         return LoadedFavoriteState(
           favouriteList: products,
           favouriteIds: ids,
         );
       });
       await emit.forEach<LoadedFavoriteState>(
         favoriteStream,
         onData: (state) => state,
         onError: (error, stackTrace) {
           return ErrorFavoriteState(
             messageError: error.toString(),
           );
         },
       );
     }catch(e){
       emit(ErrorFavoriteState(messageError: e.toString()));
     }
    }
}