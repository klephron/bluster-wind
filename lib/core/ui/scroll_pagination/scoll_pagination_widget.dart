import 'dart:developer';
import 'dart:ffi';

import 'package:flutter/material.dart';

class ScrollPaginationWidget extends StatefulWidget {
  final Function onLastPage;
  final Function fetchData;
  final Widget Function(dynamic) itemBuilder;
  final Function increasePage;
  final int totalElements;
  final List<dynamic> content;

  const ScrollPaginationWidget({
    Key? key,
    required this.onLastPage,
    required this.fetchData,
    required this.itemBuilder,
    required this.increasePage,
    required this.totalElements,
    required this.content,
  }) : super(key: key);

  @override
  State<ScrollPaginationWidget> createState() => _ScrollPaginationWidgetState();
}

class _ScrollPaginationWidgetState extends State<ScrollPaginationWidget> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  bool _fetchAllowed = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    _fetchData();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _fetchData();
    }
  }

  Future<void> _fetchData() async {
    if (!_isLoading && _fetchAllowed) {
      setState(() {
        _isLoading = true;
      });
      await widget.fetchData();
      setState(() {
        widget.increasePage.call();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollUpdateNotification>(
      onNotification: (notification) {
        if (notification.metrics.pixels >=
            notification.metrics.maxScrollExtent - 1) {
          _fetchData();
        }
        return false;
      },
      child: ListView.builder(
        physics: const ClampingScrollPhysics(),
        controller: _scrollController,
        itemCount: widget.content.length + (_isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (widget.content.length == widget.totalElements &&
              widget.totalElements != 0) {
            _fetchAllowed = false;
            widget.onLastPage();
          } else {
            _fetchAllowed = true;
          }
          if (index < widget.content.length) {
            return widget.itemBuilder(widget.content[index]);
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
    );
  }
}
