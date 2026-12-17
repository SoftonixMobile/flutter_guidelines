import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:stx_bloc_base/stx_bloc_base.dart';

import 'package:flutter_guidelines/domain/models/index.dart';
import 'package:flutter_guidelines/domain/repositories/index.dart';

typedef DashboardSummary = ({List<Post> posts, List<Chat>? chats});

typedef DashboardState = NetworkState<DashboardSummary>;

@injectable
class DashboardBloc(
  final PostsRepository _postsRepository,
  final ChatsRepository _chatsRepository,
) extends NetworkBloc<DashboardSummary, DashboardState> {
  late final StreamSubscription<List<Post>> _postsSubscription;

  this : super(const DashboardState(data: (posts: [], chats: []))) {
    _postsSubscription = _postsRepository.stream.listen((posts) {
      if (state.status.isSuccess) {
        update((posts: posts, chats: state.data.chats));
      }
    });
  }

  @override
  Future<DashboardSummary> onLazyLoad() => _load();

  @override
  Future<DashboardSummary> onLoadAsync() => _load(refresh: true);

  Future<DashboardSummary> _load({bool refresh = false}) async {
    final (posts, chats) = await (
      Future.value(_postsRepository.getPosts(refresh: refresh)),
      _loadChats(refresh: refresh),
    ).wait;

    return (posts: posts, chats: chats);
  }

  Future<List<Chat>?> _loadChats({required bool refresh}) async {
    try {
      return await _chatsRepository.getChats(refresh: refresh);
    } catch (e, stackTrace) {
      addError(e, stackTrace);

      return null;
    }
  }

  @override
  Future<void> close() async {
    await _postsSubscription.cancel();

    return await super.close();
  }
}
