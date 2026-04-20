import 'package:flutter/material.dart';

typedef LoadMoreCallback = Future<void> Function();

class InfiniteScrollHelper {
  final ScrollController _scrollController = ScrollController();
  final LoadMoreCallback onLoadMore;

  InfiniteScrollHelper({required this.onLoadMore}) {
    _scrollController.addListener(_scrollListener);
  }

  ScrollController get scrollController => _scrollController;

  void _scrollListener() {
    if (_scrollController.position.atEdge) {
      if (_scrollController.position.pixels != 0) {
        // At the bottom of the list
        onLoadMore();
      }
    }
  }

  void dispose() {
    _scrollController.dispose();
  }
}
