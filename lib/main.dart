import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/baihat_cubit.dart';
import 'cubit/goiy_cubit.dart';
import 'cubit/topphat_cubit.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => TopphatCubit()),
        BlocProvider(create: (context) => BaihatCubit()),
        BlocProvider(create: (context) => GoiyCubit()),
      ],
      child: MaterialApp(
        title: 'Playlist App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          fontFamily: 'Inter',
        ),
        home: const PlaylistScreen(),
      ),
    );
  }
}

class PlaylistScreen extends StatefulWidget {
  const PlaylistScreen({super.key});

  @override
  State<PlaylistScreen> createState() => _PlaylistScreenState();
}

class _PlaylistScreenState extends State<PlaylistScreen> {
  final ScrollController _songsScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<TopphatCubit>().fetchLatestPlaylists();
    context.read<BaihatCubit>().fetchSongs();
    context.read<GoiyCubit>().fetchRandomSongs();

    _songsScrollController.addListener(() {
      if (_songsScrollController.position.pixels >=
          _songsScrollController.position.maxScrollExtent - 100) {
        context.read<BaihatCubit>().loadMore();
      }
    });
  }

  @override
  void dispose() {
    _songsScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/img_bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text(
            'Danh Sách Phát',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 26,
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Top danh sách phát'),
              _buildTopPlaylists(),
              
              const SizedBox(height: 24),
              _buildSongsList(),

              const SizedBox(height: 24),
              _buildSectionTitle('Danh sách gợi ý'),
              _buildSuggestedSongs(),
              
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildTopPlaylists() {
    return SizedBox(
      height: 280,
      child: BlocBuilder<TopphatCubit, TopphatState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator(color: Colors.white)),
            error: (msg) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Lỗi: $msg', style: const TextStyle(color: Colors.white)),
                  TextButton(
                    onPressed: () => context.read<TopphatCubit>().fetchLatestPlaylists(),
                    child: const Text('Thử lại', style: TextStyle(color: Colors.blueAccent)),
                  )
                ],
              ),
            ),
            success: (playlists) {
              if (playlists.isEmpty) return const Center(child: Text('Không có dữ liệu', style: TextStyle(color: Colors.white)));
              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: playlists.length,
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final item = playlists[index];
                  return Container(
                    width: 280,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              item.coverImage ?? '',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(color: Colors.grey[800]),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                color: Colors.white.withOpacity(0.2),
                                child: Row(
                                  children: [
                                    const Icon(Icons.play_circle_fill, color: Colors.white, size: 36),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            item.title ?? '',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              color: Colors.white,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            '${item.songCount ?? 0} bài hát',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: Colors.white.withOpacity(0.8),
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.access_time, color: Colors.white.withOpacity(0.8), size: 16),
                                        const SizedBox(width: 4),
                                        Text('3:25', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                                        const SizedBox(width: 8),
                                        Icon(Icons.favorite_border, color: Colors.white.withOpacity(0.8), size: 16),
                                        const SizedBox(width: 4),
                                        Text('2.5k', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildSongsList() {
    return SizedBox(
      height: 220,
      child: BlocBuilder<BaihatCubit, BaihatState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator(color: Colors.white)),
            error: (msg) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Lỗi: $msg', style: const TextStyle(color: Colors.white)),
                  TextButton(
                    onPressed: () => context.read<BaihatCubit>().fetchSongs(),
                    child: const Text('Thử lại', style: TextStyle(color: Colors.blueAccent)),
                  )
                ],
              ),
            ),
            success: (songs, hasNext, nextCursor, isLoadingMore) {
              if (songs.isEmpty) return const Center(child: Text('Không có dữ liệu', style: TextStyle(color: Colors.white)));
              return ListView.separated(
                controller: _songsScrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: songs.length + (isLoadingMore ? 1 : 0),
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  if (index >= songs.length) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
                    );
                  }

                  final item = songs[index];
                  final idxString = (item.index ?? (index + 1)).toString().padLeft(2, '0');
                  
                  return Container(
                    width: 140,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                  child: Image.network(
                                    item.coverImage ?? '',
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Container(color: Colors.grey[800]),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 0,
                                left: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.purple.withOpacity(0.8),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      bottomRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    idxString,
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title ?? '',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                (item.artists ?? []).join(', '),
                                style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6)),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(Icons.access_time, color: Colors.white.withOpacity(0.6), size: 14),
                                  const SizedBox(width: 4),
                                  Text(
                                    item.duration ?? '0:00',
                                    style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6)),
                                  ),
                                  const Spacer(),
                                  Icon(Icons.favorite_border, color: Colors.white.withOpacity(0.6), size: 14),
                                  const SizedBox(width: 4),
                                  Text(
                                    '2.5k',
                                    style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildSuggestedSongs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: BlocBuilder<GoiyCubit, GoiyState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator(color: Colors.white)),
            error: (msg) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Lỗi: $msg', style: const TextStyle(color: Colors.white)),
                  TextButton(
                    onPressed: () => context.read<GoiyCubit>().fetchRandomSongs(),
                    child: const Text('Thử lại', style: TextStyle(color: Colors.blueAccent)),
                  )
                ],
              ),
            ),
            success: (songs) {
              if (songs.isEmpty) return const Center(child: Text('Không có dữ liệu', style: TextStyle(color: Colors.white)));
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: songs.length,
                itemBuilder: (context, index) {
                  final item = songs[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            child: Image.network(
                              item.coverImage ?? '',
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(color: Colors.grey[800]),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title ?? '',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                (item.artists ?? []).join(', '),
                                style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6)),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(Icons.access_time, color: Colors.white.withOpacity(0.6), size: 14),
                                  const SizedBox(width: 4),
                                  Text(
                                    item.duration ?? '0:00',
                                    style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6)),
                                  ),
                                  const Spacer(),
                                  Icon(Icons.favorite_border, color: Colors.white.withOpacity(0.6), size: 14),
                                  const SizedBox(width: 4),
                                  Text(
                                    '2.5k',
                                    style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
