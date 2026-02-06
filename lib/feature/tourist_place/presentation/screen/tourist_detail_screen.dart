import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/html_render_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/utils/launch_url_utils.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/carousel_slider_widget.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourist_dao.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourise_place_detail_cubit.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/widget/video_player_widget.dart';
import 'package:video_player/video_player.dart';

class TouristDetailScreenArg {
  final String? id;
  const TouristDetailScreenArg(this.id);
}

class TouristDetailScreen extends StatefulWidget {
  final TouristDetailScreenArg arg;

  const TouristDetailScreen({super.key, required this.arg});

  @override
  State<TouristDetailScreen> createState() => _TouristDetailScreenState();
}

class _TouristDetailScreenState extends State<TouristDetailScreen> {
  final Map<String, VideoPlayerController> _videoControllers = {};
  final Map<String, bool> _isPlaying = {};

  @override
  void initState() {
    fetchDetails();
    super.initState();
  }

  void fetchDetails() {
    context.read<TourisePlaceDetailCubit>().fetchDetails(
          id: widget.arg.id.toString(),
        );
  }

  @override
  void dispose() {
    for (var controller in _videoControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(),
      body: BlocBuilder<TourisePlaceDetailCubit, AbsNormalState<TouristDao>>(
        builder: (context, state) {
          final TouristDao tourist = state.data ?? TouristDao();

          return AbsNormalView(
            onTapToRefresh: fetchDetails,
            absNormalStatus: state.absNormalStatus,
            child: CustomScrollView(
              slivers: [
                if (tourist.videos?.isNotEmpty ?? false) ...{
                  SliverAppBar(
                    expandedHeight: 250,
                    automaticallyImplyLeading: false,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      title: TextWidget(
                        tourist.name?.np ?? 'No Name',
                        textType: TextTypeConstants.subTitle,
                        textAlign: TextAlign.center,
                      ).padLeft(left: kDefault10HorizontalSpace),
                      background: VideoCarouselPlayer(
                        videoUrls: [
                          ...(tourist.videos
                                  ?.map((video) => video.videoUrl ?? '')
                                  .toList() ??
                              []),
                        ],
                      ),
                      // background: Stack(
                      //   fit: StackFit.expand,
                      //   children: [
                      //     CarouselSlider.builder(
                      //       itemCount: tourist.videos?.length,
                      //       itemBuilder: (_, index, __) {
                      //         final VideoDao? item = tourist.videos?[index];

                      //         if (!_videoControllers
                      //             .containsKey(item?.videoUrl)) {
                      //           final controller =
                      //               VideoPlayerController.networkUrl(
                      //                   Uri.parse(item?.videoUrl ?? ''));
                      //           controller.initialize().then((_) {
                      //             setState(() {});
                      //             controller.play();
                      //             _isPlaying[item?.videoUrl ?? ''] = true;
                      //           });
                      //           _videoControllers[item?.videoUrl ?? ''] =
                      //               controller;
                      //         }
                      //         final controller =
                      //             _videoControllers[item?.videoUrl]!;
                      //         if (controller.value.isInitialized) {
                      //           return Stack(
                      //             alignment: Alignment.bottomCenter,
                      //             children: [
                      //               AspectRatio(
                      //                 aspectRatio: controller.value.aspectRatio,
                      //                 child: VideoPlayer(controller),
                      //               ),
                      //               VideoProgressIndicator(controller,
                      //                   allowScrubbing: true),
                      //               Positioned(
                      //                 bottom: 40,
                      //                 left: 20,
                      //                 child: IconButton(
                      //                   icon: Icon(
                      //                     _isPlaying[item] == true
                      //                         ? Icons.pause_circle
                      //                         : Icons.play_circle,
                      //                     size: 40,
                      //                     color: Colors.white,
                      //                   ),
                      //                   onPressed: () {
                      //                     setState(() {
                      //                       if (controller.value.isPlaying) {
                      //                         controller.pause();
                      //                         _isPlaying[item?.videoUrl ?? ''] =
                      //                             false;
                      //                       } else {
                      //                         controller.play();
                      //                         _isPlaying[item?.videoUrl ?? ''] =
                      //                             true;
                      //                       }
                      //                     });
                      //                   },
                      //                 ),
                      //               ),
                      //             ],
                      //           );
                      //         } else {
                      //           return const Center(
                      //               child: CircularProgressIndicator());
                      //         }
                      //       },
                      //       options: CarouselOptions(
                      //         autoPlay: (tourist.videos?.length ?? 0) > 1,
                      //         viewportFraction: 1,
                      //       ),
                      //     ),
                      //     DecoratedBox(
                      //       decoration: BoxDecoration(
                      //         gradient: LinearGradient(
                      //           colors: [
                      //             Colors.black.withOpacity(0.6),
                      //             Colors.transparent
                      //           ],
                      //           begin: Alignment.bottomCenter,
                      //           end: Alignment.topCenter,
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                    ),
                  ),
                },
                if (tourist.imageList?.isNotEmpty ?? false) ...{
                  SliverToBoxAdapter(
                    child: ScreenPadding(
                      child: CarouselSliderWidget(
                          isToCenter: true,
                          height: 180.h,
                          viewPortionFraction: 0.95,
                          sliderImageList: tourist.imageList
                                  ?.map((e) => CarouselSliderDao(
                                      imageUrl: e.imageUrl ?? ''))
                                  .toList() ??
                              []),
                    ),
                  ),
                },
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.location_on,
                                color: Colors.redAccent),
                            const SizedBox(width: 6),
                            Expanded(
                              child: TextWidget(
                                tourist.address?.np ?? 'No address available',
                                textType: TextTypeConstants.normal,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (tourist.importance?.np != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.orange.shade200),
                            ),
                            child: HtmlWidgetRenderWidget(
                                html: tourist.importance!.np!),
                          ),
                        const SizedBox(height: 20),
                        TextWidget("About", textType: TextTypeConstants.title),
                        const SizedBox(height: 6),
                        TextWidget(
                          tourist.description?.np ??
                              'No description available.',
                          textType: TextTypeConstants.normal,
                        ),
                        const SizedBox(height: 24),
                        if (tourist.openingDuration?.isNotEmpty == true) ...[
                          TextWidget("🕒 Opening Hours",
                              textType: TextTypeConstants.heading),
                          const SizedBox(height: 8),
                          ...tourist.openingDuration!.map((OpeningDuration d) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(d.day ?? '-',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500)),
                                Text(
                                    '${d.timeFrom ?? '-'} - ${d.timeTo ?? '-'}'),
                              ],
                            );
                          }),
                          const SizedBox(height: 24),
                        ],
                        if (tourist.feeStructure?.isNotEmpty == true) ...[
                          TextWidget("🎫 Entry Fees",
                              textType: TextTypeConstants.heading),
                          const SizedBox(height: 8),
                          ...tourist.feeStructure!.map((FeeStructure fee) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Fee ID: ${fee.feeCategoryId ?? "-"}'),
                                Text('Rs. ${fee.amount ?? "-"}'),
                              ],
                            );
                          }),
                          const SizedBox(height: 24),
                        ],
                        if (tourist.coordinates != null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextWidget("📍 Location",
                                  textType: TextTypeConstants.heading),
                              const SizedBox(height: 8),
                              GestureDetector(
                                onTap: () {
                                  Map<String, dynamic> coordinates = (tourist
                                              .coordinates?.isNotEmpty ??
                                          false)
                                      ? jsonDecode(tourist.coordinates ?? '')
                                      : {};
                                  double latitude = double.tryParse(
                                          coordinates['lat']?.toString() ??
                                              '0') ??
                                      0.0;
                                  double longitude = double.tryParse(
                                          coordinates['long']?.toString() ??
                                              '0') ??
                                      0.0;

                                  MapUtils.openMap(latitude, longitude);
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Stack(
                                    children: [
                                      Image.network(
                                        tourist.mapImage ??
                                            'https://via.placeholder.com/150',
                                        height: 150,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                      Positioned(
                                        bottom: 10,
                                        right: 10,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.black.withOpacity(0.6),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: const Text(
                                            'View on Map',
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
