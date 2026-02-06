import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/dropdown_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/permission_service/custom_permission_mx.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:photo_manager/photo_manager.dart';

class AlbumData {
  String name;
  String id;
  AlbumData({
    required this.name,
    required this.id,
  });

  @override
  String toString() => "$name";
}

class CustomImagePickerViewModel {
  CustomImagePickerViewModel(
      {this.type = RequestType.common,
      this.maxImage = 1,
      this.noImgLimit = false,
      this.isForAsk = false,
      this.previouslySelected = const []});
  final RequestType type;
  final int maxImage;
  final bool noImgLimit;
  bool isForAsk;

  final List<AssetEntity> previouslySelected;
}

class CustomImagePicker extends StatefulWidget {
  const CustomImagePicker({
    super.key,
    required this.viewModel,
  });
  final CustomImagePickerViewModel viewModel;

  @override
  State<CustomImagePicker> createState() => _CustomImagePickerState();
}

class _CustomImagePickerState extends State<CustomImagePicker>
    with CustomPermissionHandlerMx {
  late ScrollController scrollController;

  int currentPage = 0;
  int? lastPage;

  List<AssetPathEntity> albums = [];

  final ValueNotifier<List<AssetEntity>> _allMedia = ValueNotifier([]);

  /// this list will be returned back.
  final ValueNotifier<List<AssetEntity>> _selectedMedia =
      ValueNotifier<List<AssetEntity>>([]);

  /// this is for dropdown menu for albums
  final ValueNotifier<List<AlbumData>> _albumData = ValueNotifier([]);
  final ValueNotifier<AssetPathEntity?> _currentAlbum = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
    if (widget.viewModel.previouslySelected.isNotEmpty) {
      _selectedMedia.value = widget.viewModel.previouslySelected;
    }
    _fetchAlbum();
  }

  _handleScrollEvent(ScrollNotification scroll) {
    if (scroll.metrics.pixels / scroll.metrics.maxScrollExtent > 0.33) {
      if (currentPage != lastPage) {
        _fetchNewMedia(_currentAlbum.value);
      }
    }
  }

  _fetchAlbum() async {
    var result = await PhotoManager.requestPermissionExtend();

    if (result != PermissionState.denied) {
      albums = await PhotoManager.getAssetPathList(type: widget.viewModel.type);
      if (albums.isNotEmpty) {
        albums.forEach((element) {
          _albumData.value.add(AlbumData(name: element.name, id: element.id));
        });
        _currentAlbum.value = albums[0];
        _fetchNewMedia(_currentAlbum.value);
      }
    } else {
      PhotoManager.openSetting();
    }
  }

  _fetchNewMedia(AssetPathEntity? album) async {
    if (album != null) {
      lastPage = currentPage;
      _allMedia.value = await album.getAssetListPaged(
        page: currentPage,
        size: 60,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        customTitleWidget: ValueListenableBuilder<AssetPathEntity?>(
          valueListenable: _currentAlbum,
          builder: (_, currentAlbum, __) {
            return Visibility(
              visible: currentAlbum != null,
              child: ValueListenableBuilder<List<AlbumData>>(
                valueListenable: _albumData,
                builder: (_, albumData, child) {
                  return albumData.isNotEmpty
                      ? CustomDropdownWidget<AlbumData>(
                          dropdownValue: albumData.firstWhere(
                              (element) => element.id == currentAlbum?.id),
                          filterList: albumData,
                          onPressed: (selectedMedia) {
                            currentPage = 0;
                            _allMedia.value = [];
                            AssetPathEntity selectedAlbum = albums.firstWhere(
                                (element) => element.id == selectedMedia?.id);

                            _currentAlbum.value = selectedAlbum;
                            _fetchNewMedia(selectedAlbum);
                          },
                          isIconButton: true,
                          icon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextWidget(
                                currentAlbum?.name ?? "Album",
                                color: ColorModel(
                                    lightModeColor: Colors.white,
                                    darkModeColor: Colors.white),
                              ),
                              const Icon(Icons.arrow_drop_down),
                            ],
                          ),
                        )
                      : const SizedBox();
                },
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: ValueListenableBuilder<List<AssetEntity>>(
        valueListenable: _selectedMedia,
        builder: (_, selectedMedia, __) {
          return Visibility(
            visible: selectedMedia.isNotEmpty,
            child: Container(
              width: 1.sw,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              color: Theme.of(context).scaffoldBackgroundColor,
              child: ScreenPadding(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ButtonWidget(
                      height: 50.h,
                      debounceDuration: 0,
                      width: 0.3.sw,
                      title: "Clear",
                      onTap: () {
                        _selectedMedia.value = [];
                      },
                    ),
                    ButtonWidget(
                      debounceDuration: 0,
                      height: 51.h,
                      width: 0.3.sw,
                      onTap: () async {
                        getIt<NavigationService>().pop(selectedMedia);
                      },
                      title: widget.viewModel.isForAsk
                          ? "Crop"
                          : "Submit (${selectedMedia.length})",
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      body: Column(
        children: [
          if (!widget.viewModel.noImgLimit) ...[
            if (widget.viewModel.maxImage > 1) ...[
              TextWidget(
                  "You can choose up to ${widget.viewModel.maxImage} media"),
            ],
          ],
          Expanded(
            child: NotificationListener<ScrollNotification>(
              onNotification: (ScrollNotification scroll) {
                _handleScrollEvent(scroll);
                return false;
              },
              child: ValueListenableBuilder<List<AssetEntity>>(
                valueListenable: _allMedia,
                builder: (_, allMedia, __) {
                  return (allMedia.isEmpty)
                      ? const Center(
                          child: TextWidget(
                            "No Image in the Gallery",
                            textType: TextTypeConstants.display,
                          ),
                        )
                      : GridView.builder(
                          shrinkWrap: true,
                          primary: false,
                          itemCount: allMedia.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3),
                          itemBuilder: (BuildContext context, int index) {
                            return _buildMedia(allMedia[index]);
                          },
                        );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedia(AssetEntity media) {
    return FutureBuilder(
      future: media.thumbnailDataWithSize(const ThumbnailSize(200, 200)),
      builder: (BuildContext context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return ValueListenableBuilder<List<AssetEntity>>(
              valueListenable: _selectedMedia,
              builder: (_, selectedMedia, __) {
                bool contains =
                    selectedMedia.any((element) => element.id == media.id);

                return InkWell(
                  onTap: () {
                    List<AssetEntity> tempMedias = [];
                    tempMedias.addAll(selectedMedia);

                    if (contains) {
                      tempMedias
                          .removeWhere((element) => element.id == media.id);
                    } else {
                      // if (selectedMedia.length > 2) {
                      //   showToast(
                      //       "You have selected ${selectedMedia.length} files");
                      // }
                      if (!widget.viewModel.noImgLimit) {
                        if (selectedMedia.length < widget.viewModel.maxImage) {
                          tempMedias.add(media);
                        } else {
                          showToast(
                              message:
                                  "You can only select upto ${widget.viewModel.maxImage} files");
                        }
                      } else {
                        tempMedias.add(media);
                      }
                    }
                    _selectedMedia.value = tempMedias;
                  },
                  child: Stack(
                    children: <Widget>[
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: contains
                                ? Colors.black.withValues(alpha: 0.5)
                                : const Color(0xFF000000),
                          ),
                          image: DecorationImage(
                            image: MemoryImage(
                              snapshot.data!,
                            ),
                            fit: BoxFit.cover,
                            colorFilter: contains
                                ? ColorFilter.mode(
                                    Colors.black.withValues(alpha: 0.3),
                                    BlendMode.multiply)
                                : null,
                            // opacity: contains ? 0.1 : 1.0,
                          ),
                        ),
                      ),
                      if (contains) ...[
                        Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: CircleAvatar(
                              maxRadius: 16.r,
                              backgroundColor: getColorByTheme(
                                  context: context,
                                  colorClass: AppColors.blackColor),
                              child: TextWidget(
                                (selectedMedia.indexWhere((element) =>
                                            element.id == media.id) +
                                        1)
                                    .toString(),
                                textType: TextTypeConstants.heading,
                                // color: Colors.amber[600],
                              ),
                            ),
                          ),
                        ),
                      ],
                      if (media.type == AssetType.video)
                        const Align(
                          alignment: Alignment.bottomRight,
                          child: Padding(
                            padding: EdgeInsets.only(right: 5, bottom: 5),
                            child: Icon(
                              Icons.videocam,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              });
        }
        return const SizedBox();
      },
    );
  }
}
