import 'dart:ui';
import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';

// Configure logging utility
class Logger {
  static void info(String message) {
    print('[INFO] $message');
  }

  static void warning(String message) {
    print('[WARNING] $message');
  }

  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    print('[ERROR] $message');
    if (error != null) {
      print(error);
    }
    if (stackTrace != null) {
      print(stackTrace);
    }
  }
}

void main() {
  runApp(const AuraMusicApp());
}

class AuraMusicApp extends StatelessWidget {
  const AuraMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aura Music',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.white,
      ),
      home: const DiscoverScreen(),
    );
  }
}

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  List<dynamic> _tracks = [];
  bool _isLoading = true;
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isAudioLoading = false;
  String? _currentTrackId;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    Logger.info('Initializing DiscoverScreen');
    fetchTrendingMusic();
    _audioPlayer.onPlayerStateChanged.listen((state) {
      setState(() {
        _isPlaying = state == PlayerState.playing;
        // Since PlayerState doesn't have buffering in audioplayers 6.6.0,
        // we'll determine loading state differently
        // For now, we'll consider it loading when not playing and we have a track ID
        _isAudioLoading = !_isPlaying && _currentTrackId != null;
      });
    });
    _audioPlayer.onPlayerComplete.listen((event) {
      Logger.info('Audio playback completed');
      setState(() {
        _isPlaying = false;
        _isAudioLoading = false;
        _currentTrackId = null;
      });
    });
    // Handle errors through onError parameter of onLog.listen since onPlayerError doesn't exist
    _audioPlayer.onLog.listen((event) {
      // We don't need to check the event level here since errors come through onError
      // This is just for regular log messages
    }, onError: (error) {
      Logger.error('Audio playback error', error);
      setState(() {
        _isAudioLoading = false;
        // Optionally show error to user
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> fetchTrendingMusic() async {
    Logger.info('Fetching trending music from backend');
    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/trending'),
      ).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        Logger.info('Successfully fetched trending music');
        setState(() {
          _tracks = data['tracks'];
          _isLoading = false;
        });
      } else {
        Logger.warning('Backend returned non-200 status: ${response.statusCode}');
        setState(() => _isLoading = false);
      }
    } catch (e) {
      Logger.error('Error fetching trending music', e);
      setState(() => _isLoading = false);
    }
  }

  Future<void> _playTrack(String videoId) async {
    Logger.info('Starting playback for track: $videoId');
    setState(() {
      _isAudioLoading = true;
      _currentTrackId = videoId;
    });
    try {
      await _audioPlayer.stop(); // Stop any current playback
      final url = 'http://127.0.0.1:8000/stream/$videoId';
      await _audioPlayer.play(UrlSource(url));
      Logger.info('Playback started successfully for track: $videoId');
    } on Exception catch (e) {
      Logger.error('Error playing track: $videoId', e);
      setState(() {
        _isAudioLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              const SliverAppBar(
                expandedHeight: 250.0,
                floating: false,
                pinned: true,
                backgroundColor: Colors.black,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text('Discover', style: TextStyle(fontWeight: FontWeight.bold)),
                  background: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF4A00E0), Colors.black],
                      ),
                    ),
                  ),
                ),
              ),
              if (_isLoading)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator(color: Colors.white)),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final track = _tracks[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            track['cover_url'],
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              width: 50, height: 50, color: Colors.grey,
                              child: const Icon(Icons.music_note, color: Colors.white54),
                            ),
                          ),
                        ),
                        title: Text(
                          track['title'],
                          style: const TextStyle(fontWeight: FontWeight.w600),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(track['artist'], style: const TextStyle(color: Colors.grey)),
                        trailing: const Icon(Icons.more_horiz, color: Colors.grey),
                        onTap: () => _playTrack(track['id']),
                      );
                    },
                    childCount: _tracks.length,
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
          // The Frosted Glass Mini Player
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 90,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    border: Border(
                      top: BorderSide(color: Colors.white.withOpacity(0.1), width: 0.5),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 48, height: 48,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)]
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.graphic_eq, color: Colors.white),
                            ),
                            const SizedBox(width: 15),
                            _isAudioLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  )
                                : _isPlaying
                                    ? Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _currentTrackId != null &&
                                                    _tracks.any((t) => t['id'] == _currentTrackId)
                                                ? _tracks.firstWhere((t) => t['id'] == _currentTrackId)['title']
                                                : 'Unknown Track',
                                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          SizedBox(height: 2),
                                          Text(
                                            _currentTrackId != null &&
                                                    _tracks.any((t) => t['id'] == _currentTrackId)
                                                ? _tracks.firstWhere((t) => t['id'] == _currentTrackId)['artist']
                                                : 'Unknown Artist',
                                            style: const TextStyle(color: Colors.grey, fontSize: 13),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      )
                                    : const Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Not Playing', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                          SizedBox(height: 2),
                                          Text('Select a track to start', style: TextStyle(color: Colors.grey, fontSize: 13)),
                                        ],
                                      ),
                          ],
                        ),
                        IconButton(
                          icon: Icon(
                            _isPlaying ? Icons.pause : Icons.play_arrow,
                            size: 38,
                            color: Colors.white,
                          ),
                          onPressed: _isPlaying
                              ? () => _audioPlayer.pause()
                              : _currentTrackId != null
                                  ? () => _audioPlayer.resume()
                                  : null,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}