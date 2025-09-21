import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'view_state.dart';

class ViewCubit extends Cubit<ViewState> {
  ViewCubit() : super(ViewOffers());

  void viewOffers() {
    emit(ViewOffers());
  }

  void viewReviews() {
    emit(ViewReviews());
  }
}
