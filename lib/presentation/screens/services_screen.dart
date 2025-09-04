import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/services_cubit.dart';
import '../cubit/services_state.dart';
import '../widgets/service_list.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) {
      context.read<ServicesCubit>().switchTab(_tabController.index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Services'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(
              icon: Icon(Icons.list),
              text: 'All Services',
            ),
            Tab(
              icon: Icon(Icons.favorite),
              text: 'Favorites',
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ServicesCubit>().loadServices(refresh: true);
            },
          ),
        ],
      ),
      body: BlocBuilder<ServicesCubit, ServicesState>(
        builder: (context, state) {
          return state.when(
            initial: () {
              // Load services when we're in initial state
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.read<ServicesCubit>().loadServices();
              });
              return const LoadingWidget();
            },
            loading: () => const LoadingWidget(),
            error: (message) => CustomErrorWidget(
              message: message,
              onRetry: () {
                context.read<ServicesCubit>().loadServices(refresh: true);
              },
            ),
            loaded: (services, favoriteServices, currentTab, hasMore, isLoadingMore, error) {
              if (error != null) {
                return CustomErrorWidget(
                  message: error,
                  onRetry: () {
                    context.read<ServicesCubit>().loadServices(refresh: true);
                  },
                );
              }

              return TabBarView(
                controller: _tabController,
                children: [
                  // All Services Tab
                  ServiceList(
                    services: services,
                    favoriteServices: favoriteServices,
                    hasMore: hasMore,
                    isLoadingMore: isLoadingMore,
                    onLoadMore: () {
                      context.read<ServicesCubit>().loadMoreServices();
                    },
                    onToggleFavorite: (serviceId) {
                      context.read<ServicesCubit>().toggleFavorite(serviceId);
                    },
                  ),
                  // Favorites Tab
                  ServiceList(
                    services: favoriteServices,
                    favoriteServices: favoriteServices,
                    hasMore: false,
                    isLoadingMore: false,
                    onLoadMore: null,
                    onToggleFavorite: (serviceId) {
                      context.read<ServicesCubit>().toggleFavorite(serviceId);
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
