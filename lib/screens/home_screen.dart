import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../models/view_state.dart';
import '../services/weather_service.dart';
import '../services/storage_service.dart';
import '../utils/app_theme.dart';
import '../widgets/weather_search_bar.dart';
import '../widgets/weather_hero_card.dart';
import '../widgets/weather_data_strip.dart';
import '../widgets/loading_view.dart';
import '../widgets/error_view.dart';
import '../widgets/recent_searches_list.dart';
import '../widgets/idle_view.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});


  @override
  State<HomeScreen> createState() => _HomeScreenState();

}


class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final WeatherService _weatherService = WeatherService();
  final StorageService _storageService = StorageService();
  final TextEditingController _searchController = TextEditingController();

  ViewState _state = ViewState.idle;
  WeatherModel? _weather;
  String _errorMessage = '';
  List<String> _recentSearches = [];
  late final AnimationController _entranceController;
  late final Animation<double> _entranceFade;
  late final Animation<Offset> _entranceSlide;
  Future<void> _onRefresh() async {
    if (_weather != null) {
      await _searchWeather(_weather!.cityName);
    }
  }

  @override
  void initState() {
    super.initState();
    _loadRecentSearches();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _entranceFade = CurvedAnimation(parent: _entranceController, curve: Curves.easeOut);
    _entranceSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(_entranceFade);

    _entranceController.forward();
  }

  Future<void> _loadRecentSearches() async {
    final searches = await _storageService.getRecentSearches();
    setState(() {
      _recentSearches = searches;
    });
  }

  Future<void> _searchWeather(String cityName) async {
    if (cityName.trim().isEmpty) return;

    setState(() {
      _state = ViewState.loading;
    });

    try {
      final weather = await _weatherService.fetchWeather(cityName.trim());
      await _storageService.addRecentSearch(weather.cityName);
      await _loadRecentSearches();

      setState(() {
        _weather = weather;
        _state = ViewState.success;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
        _state = ViewState.error;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: _state == ViewState.idle,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop) {
            setState(() {
              _state = ViewState.idle;
              _weather = null;
              _searchController.clear();
            });

          }
        },
        child: Scaffold(
      backgroundColor: AppColors.cloudWhite,
        body: SafeArea(
          child: RefreshIndicator(
            color: AppColors.amberAccent,
            onRefresh: _onRefresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(20),
          child: Column(

              crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FadeTransition(
                opacity: _entranceFade,
                child: Text(
                  'Weather Forecast',
                  style: AppFonts.cityName(color: AppColors.deepSlate),
                ),
              ),
              const SizedBox(height: 16),
              FadeTransition(
                opacity: _entranceFade,
                child: SlideTransition(
                  position: _entranceSlide,
                  child: WeatherSearchBar(
                    controller: _searchController,
                    onSubmitted: _searchWeather,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.05),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: Container(
                  key: ValueKey(_state),
                  child: _buildContent(),
                ),
              ),
              if (_state == ViewState.idle) ...[
                const SizedBox(height: 24),
                RecentSearchesList(
                  searches: _recentSearches,
                  onTap: (city) {
                    _searchController.text = city;

                    _searchWeather(city);
                  },
                ),
              ],
            ],
          ),
            ),
          ),
        ),
        ),
    );
  }

  Widget _buildContent() {
    switch (_state) {
      case ViewState.idle:
        return const IdleView();
      case ViewState.loading:
        return const LoadingView();
      case ViewState.error:
        return ErrorView(message: _errorMessage);
      case ViewState.success:
        return Column(
          children: [
            WeatherHeroCard(weather: _weather!),
            const SizedBox(height: 16),
            WeatherDataStrip(weather: _weather!),
          ],
        );

    }
  }
}