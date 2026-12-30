import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:ur_comfort_app/common/size.dart';
import 'package:ur_comfort_app/core/bloc/bloc_state_data_builder.dart';
import 'package:ur_comfort_app/features/home_page/presentation/manager/home_page/home_page_bloc.dart';
import '../../../../../common/shimmer/ad/ad_shimmer.dart';
import '../../../../../core/bloc/app_state_bloc.dart';
import '../../../data/models/ad_model.dart';
import '../../pages/ad_detail.dart';

class AppAd extends StatelessWidget {
  const AppAd({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomePageBloc, HomePageState, BlocStateData<AdModel>>(
      selector: (state) => state.adState,
      builder: (context, state) {
        return BlocStateDataBuilder(
          data: state,
          onLoading: const AdShimmer(),
          onSuccess: (state) {
            if (state!.data.isEmpty) {
              return  Container();
            }

            return Column(
              spacing: 5,
              children: [
                CarouselSlider(
                  items:
                      state.data.map((ad) {
                        return Builder(
                          builder: (BuildContext context) {
                            return GestureDetector(
                              onTap: () {
                                context.pushNamed(
                                  AdDetail.name,
                                  extra: ad, // هنا نمرر الكائن ad
                                );
                              },
                              child: AnimatedScale(
                                duration: const Duration(milliseconds: 200),
                                scale: 1.0,
                                child: SizedBox(
                                  width: width(241),
                                  height: height(130),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8.0),
                                    child: CachedNetworkImage(
                                      imageUrl: ad.image.url,
                                      fit: BoxFit.cover,
                                      placeholder:
                                          (context, url) => Container(
                                            color:
                                                Colors
                                                    .grey[300], // Placeholder color while loading
                                          ),
                                      errorWidget:
                                          (context, url, error) => Container(
                                            color: Colors.grey[200],
                                            child: const Icon(Icons.error),
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      }).toList(),
                  options: CarouselOptions(
                    height: height(130),
                    viewportFraction: 0.7,
                    autoPlay: true,
                    autoPlayInterval: const Duration(seconds: 3),
                    enableInfiniteScroll: true,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.2,
                    enlargeStrategy: CenterPageEnlargeStrategy.scale,
                  ),
                ),
                Text(
                  "يمكنك الضفط على الاعلان لرؤيته بشكل أفضل",
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(fontSize: 10),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _LoadingAd extends StatelessWidget {
  const _LoadingAd({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width(241),
      height: height(130),
      child: const Center(child: CircularProgressIndicator()),
    );
  }
}

class _NoAdsAvailable extends StatelessWidget {
  const _NoAdsAvailable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width(241),
      height: height(130),
      child: Center(
        child: Text(
          'No ads available',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
