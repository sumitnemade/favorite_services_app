import 'package:flutter/material.dart';
import '../../domain/entities/service_entity.dart';
import 'service_card.dart';
import 'loading_widget.dart';

class ServiceList extends StatefulWidget {
  final List<ServiceEntity> services;
  final List<ServiceEntity> favoriteServices;
  final bool hasMore;
  final bool isLoadingMore;
  final VoidCallback? onLoadMore;
  final Function(int) onToggleFavorite;

  const ServiceList({
    super.key,
    required this.services,
    required this.favoriteServices,
    required this.hasMore,
    required this.isLoadingMore,
    this.onLoadMore,
    required this.onToggleFavorite,
  });

  @override
  State<ServiceList> createState() => _ServiceListState();
}

class _ServiceListState extends State<ServiceList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (widget.hasMore && !widget.isLoadingMore && widget.onLoadMore != null) {
        widget.onLoadMore!();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.services.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No services found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        // This will be handled by the parent widget
      },
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: widget.services.length + (widget.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= widget.services.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: LoadingWidget()),
            );
          }

          final service = widget.services[index];
          final isFavorite = widget.favoriteServices.any((fav) => fav.id == service.id);

          return ServiceCard(
            service: service,
            isFavorite: isFavorite,
            onToggleFavorite: () => widget.onToggleFavorite(service.id),
          );
        },
      ),
    );
  }
}
