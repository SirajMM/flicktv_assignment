import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/usecases/get_confetti_burst.dart';
import '../../domain/usecases/get_money_features.dart';
import '../animations/intro_timeline.dart';
import '../controllers/money_screen_controller.dart';
import '../widgets/add_money_button.dart';
import '../widgets/animated_wallet.dart';
import '../widgets/backdrop.dart';
import '../widgets/brand.dart';
import '../widgets/circle_button.dart';
import '../widgets/confetti_layer.dart';
import '../widgets/feature_card.dart';
import '../widgets/gift_card_row.dart';
import '../widgets/reveal.dart';

class MoneyPage extends StatefulWidget {
  const MoneyPage({
    super.key,
    required this.getMoneyFeatures,
    required this.getConfettiBurst,
  });

  final GetMoneyFeatures getMoneyFeatures;
  final GetConfettiBurst getConfettiBurst;

  @override
  State<MoneyPage> createState() => _MoneyPageState();
}

class _MoneyPageState extends State<MoneyPage> with TickerProviderStateMixin {
  static const double _kReferenceHeight = 760;
  static const double _kMinHeroScale = 0.78;
  static const double _kContentMaxWidth = 480;

  late final MoneyScreenController _controller = MoneyScreenController(
    vsync: this,
    getMoneyFeatures: widget.getMoneyFeatures,
    getConfettiBurst: widget.getConfettiBurst,
  );
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _controller.play());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final timeline = _controller.timeline;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          Positioned.fill(
            child: FadeTransition(
              opacity: timeline.backdrop,
              child: const Backdrop(),
            ),
          ),
          Positioned.fill(
            child: ConfettiLayer(
              controller: _controller.confettiController,
              particles: _controller.particles,
              origin: Offset(screen.width * 0.5, screen.height * 0.40),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _StickyAppBar(
                  scroll: _scrollController,
                  onReplay: _controller.play,
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final h = constraints.maxHeight;
                      final heroScale = (h / _kReferenceHeight).clamp(
                        _kMinHeroScale,
                        1.0,
                      );

                      return SingleChildScrollView(
                        controller: _scrollController,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: h),
                          child: IntrinsicHeight(
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: _kContentMaxWidth,
                                ),
                                child: Column(
                                  children: [
                                    const Spacer(flex: 2),
                                    _hero(heroScale, h),
                                    SizedBox(height: 32 * heroScale),
                                    _bottomContent(timeline),
                                    const Spacer(flex: 3),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _hero(double heroScale, double availableHeight) {
    final timeline = _controller.timeline;
    final liftTravel = (availableHeight * 0.16).clamp(60.0, 130.0);

    return AnimatedBuilder(
      animation: timeline.lift,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, (1 - timeline.lift.value) * liftTravel),
        child: child,
      ),
      child: Column(
        children: [
          FadeTransition(
            opacity: timeline.walletFade,
            child: AnimatedBuilder(
              animation: timeline.walletPop,
              builder: (_, child) => Transform.scale(
                scale: timeline.walletPop.value.clamp(0.0, 1.4),
                child: child,
              ),
              child: AnimatedWallet(size: 132 * heroScale),
            ),
          ),
          SizedBox(height: 18 * heroScale),
          FadeTransition(
            opacity: timeline.brandFade,
            child: AnimatedBuilder(
              animation: timeline.brandRise,
              builder: (_, child) => Transform.translate(
                offset: Offset(0, (1 - timeline.brandRise.value) * 22),
                child: child,
              ),
              child: const Brand(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomContent(IntroTimeline timeline) {
    final features = _controller.features;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < features.length; i++) ...[
            Reveal(
              animation: timeline.cardForIndex(i),
              child: FeatureCard(item: features[i]),
            ),
            if (i < features.length - 1) const SizedBox(height: 12),
          ],
          const SizedBox(height: 18),
          Reveal(animation: timeline.button, child: const AddMoneyButton()),
          const SizedBox(height: 12),
          Reveal(animation: timeline.gift, child: const GiftCardRow()),
          const SizedBox(height: 6),
          FadeTransition(
            opacity: Tween<double>(
              begin: 0,
              end: 0.12,
            ).animate(timeline.watermark),
            child: const Text(
              AppStrings.watermark,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.w800,
                height: 1.05,
              ),
            ),
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}

class _StickyAppBar extends StatelessWidget {
  const _StickyAppBar({required this.scroll, required this.onReplay});

  static const double height = 56;
  static const double fadeDistance = 60;
  static const Key titleOpacityKey = ValueKey('sticky_app_bar_title');

  final ScrollController scroll;
  final VoidCallback onReplay;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: scroll,
      builder: (context, _) {
        final offset = scroll.hasClients ? scroll.offset : 0.0;
        final t = (offset / fadeDistance).clamp(0.0, 1.0);

        return Container(
          height: height,
          decoration: BoxDecoration(
            color: AppColors.bg.withValues(alpha: t),
            border: Border(
              bottom: BorderSide(
                color: AppColors.cardBorder.withValues(alpha: t * 0.7),
                width: 0.5,
              ),
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Opacity(
                  key: titleOpacityKey,
                  opacity: t,
                  child: const Center(child: _AppBarTitle()),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleButton(
                      icon: Icons.arrow_back_ios_new_rounded,
                      onTap: () {},
                    ),
                    CircleButton(
                      icon: Icons.settings_outlined,
                      onTap: onReplay,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AppBarTitle extends StatelessWidget {
  const _AppBarTitle();

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        style: TextStyle(color: Colors.white, fontSize: 18, height: 1.0),
        children: [
          TextSpan(
            text: '${AppStrings.brandLine1} ',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          TextSpan(
            text: AppStrings.brandLine2,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }
}
