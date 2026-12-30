import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/size.dart';
import '../../../../../generated/assets.dart';
import '../../manager/image_display/display_image_bloc.dart';

import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';

class BigImage extends StatefulWidget {
  final bool isVideo;
  const BigImage({super.key, required this.isVideo});

  @override
  State<BigImage> createState() => _BigImageState();
}

class _BigImageState extends State<BigImage> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  bool _isInitializing = false;
  String? _currentVideoUrl;

  @override
  void dispose() {
    _disposeVideoControllers();
    super.dispose();
  }

  Future<void> _disposeVideoControllers() async {
    await _chewieController?.pause();
    await _videoController?.pause();
    _chewieController?.dispose();
    _videoController?.dispose();
    _chewieController = null;
    _videoController = null;
  }

  Future<void> _initializeVideo(String url) async {
    if (!url.endsWith('.mp4') || url == _currentVideoUrl) return;

    setState(() {
      _isInitializing = true;
      _currentVideoUrl = url;
    });

    try {
      await _disposeVideoControllers();

      _videoController = url.startsWith('http')
          ? VideoPlayerController.networkUrl(Uri.parse(url))
          : VideoPlayerController.asset(url);

      // Add listener to detect when video ends
      _videoController!.addListener(_videoListener);

      await _videoController!.initialize();
      if (!mounted) return;

      _chewieController = ChewieController(
        videoPlayerController: _videoController!,
        autoPlay: false,
        looping: false,
        allowFullScreen: true,
        allowMuting: true,
        showControls: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: Theme.of(context).colorScheme.primary,
          handleColor: Theme.of(context).colorScheme.primary,
          backgroundColor: Colors.grey,
          bufferedColor: Colors.grey[300]!,
        ),
        // Prevent auto-pause when app loses focus
        autoInitialize: true,
      );
    } catch (e) {
      debugPrint('Video initialization error: $e');
    } finally {
      if (mounted) {
        setState(() => _isInitializing = false);
      }
    }
  }
  void _videoListener() {
    if (_videoController!.value.hasError) {
      debugPrint('Video error: ${_videoController!.value.errorDescription}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DisplayImageBloc, DisplayImageState>(
      builder: (context, state) {
        if (state.imageUrl.endsWith('.mp4') &&
            state.imageUrl != _currentVideoUrl) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _initializeVideo(state.imageUrl);
          });
        }

        return Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: height(2)),
            child: SizedBox(
              height: height(widget.isVideo?400:  200),
              width: double.infinity,
              child: _buildContent(state),
            ),
          ),
        );
      },
    );
  }


  Widget _buildContent(DisplayImageState state) {
    if (state.imageUrl.endsWith('.mp4')) {
      if (_isInitializing) {
        return Center(child: CircularProgressIndicator());
      }
      if (_chewieController != null &&
          _chewieController!.videoPlayerController.value.isInitialized) {
        return Chewie(controller: _chewieController!);
      }
      return Center(child: Text('Video not available'));
    }

    // ✅ تحقق إذا كانت صورة محلية
    if (state.imageUrl == Assets.imagesLogo) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: height(200),
            width: width(200),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(Assets.imagesLogo),
                fit: BoxFit.contain,
              ),
            ),
          ),
          Text(
            "قم باختيار صورة ليتم عرضها هنا",
            style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.primary),
            textAlign: TextAlign.center,

          ),
        ],
      );
    }

    // ✅ باقي الصور (شبكة)
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: CachedNetworkImageProvider(state.imageUrl),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}


// state.imageUrl.isEmpty ? Assets.imagesKing : state.imageUrl,

