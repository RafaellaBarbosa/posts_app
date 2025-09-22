import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:posts_app/model/post_model.dart';
import 'package:posts_app/services/post_api.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  final PostApi api;

  PostCubit(this.api) : super(PostInitial());

  Future<void> fetchPosts() async {
    emit(PostLoading());
    try {
      final data = await api.getPosts();
      emit(PostLoaded(data));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }
}
