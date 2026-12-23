import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'likes_cubit.dart';
import 'likes_repository.dart';
import 'likes_state.dart';

void main() {
  final repository = FakeLikesRepository();
  runApp(
    BlocProvider(
      create: (_) => LikesCubit(repository)..load(),
      child: MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.indigo),
        home: LikesPage(repository: repository),
      ),
    ),
  );
}

class LikesPage extends StatefulWidget {
  LikesPage({super.key, required this.repository});

  final FakeLikesRepository repository;

  @override
  State<LikesPage> createState() => _LikesPageState();
}

class _LikesPageState extends State<LikesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Лайки'),
        actions: [
          IconButton(
            tooltip: 'Перезагрузить',
            icon: Icon(Icons.refresh),
            onPressed: () => context.read<LikesCubit>().load(),
          ),
        ],
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: Text('Сервер падает'),
            value: widget.repository.shouldFail,
            onChanged: (v) => setState(() => widget.repository.shouldFail = v),
          ),
          Expanded(
            child: BlocConsumer<LikesCubit, LikesState>(
              listenWhen: (before, after) =>
                  before is LikesLoaded &&
                  after is LikesLoaded &&
                  after.failureCount > before.failureCount,
              listener: (context, _) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(
                        'Не получилось сохранить, вернули как было',
                      ),
                    ),
                  );
              },
              builder: (context, state) => switch (state) {
                LikesLoading() => Center(child: CircularProgressIndicator()),
                LikesEmpty() => Center(child: Text('Постов пока нет')),
                LikesError() => Center(
                  child: FilledButton(
                    onPressed: () => context.read<LikesCubit>().load(),
                    child: Text('Ошибка загрузки. Повторить'),
                  ),
                ),
                LikesLoaded(:final items) => ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, i) => _PostTile(item: items[i]),
                ),
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PostTile extends StatelessWidget {
  _PostTile({required this.item});

  final LikeItem item;

  @override
  Widget build(BuildContext context) {
    final post = item.visible;

    return ListTile(
      title: Text(post.title),
      subtitle: Text(item.pending ? 'Отправляется…' : 'Сохранено'),
      trailing: TextButton.icon(
        onPressed: () => context.read<LikesCubit>().toggle(post.id),
        icon: Icon(post.liked ? Icons.favorite : Icons.favorite_border),
        label: Text('${post.likes}'),
      ),
    );
  }
}
