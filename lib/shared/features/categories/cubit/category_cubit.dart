import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/shared/features/categories/cubit/category_state.dart';
import 'package:user_app/shared/models/category_model.dart';
import 'package:user_app/shared/repos/category_repo.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryRepo repo;
  CategoryCubit(this.repo) : super(CategoryInitial());

  static CategoryCubit get(BuildContext context) => BlocProvider.of(context);

  Future<void> fetchCategories() async {
    emit(CategoryLoading());
    try {
      final categories = await repo.getAllCategories();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryLoaded([]));
    }
  }

  void addCategory(CategoryModel category) async {
    await repo.addCategory(category);
    fetchCategories();
  }
}
