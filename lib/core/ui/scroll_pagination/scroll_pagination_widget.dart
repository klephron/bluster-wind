import 'package:flutter/material.dart';

/// *
/// Если на странице кроме списка нет ничего, что должно скролиться, и список нужно растянуть на весь экран
/// (как на странице CommentsListScreen), то нужно передать пустой ScrollController() в scrollController, и isMainScroll = true.
/// Если на странице кроме списка должно скролиться что-то еще (как в ProfileScreen), то передавать scrollController из вне,
/// который там присоединен к другому скролящемуся виджету, и isMainScroll = false
class ScrollPaginationWidget<T> extends StatefulWidget {
  final Function onLastPage;
  final Function fetchData;
  final Widget Function(T, int) itemBuilder;
  final Function increasePage;
  final int totalElements;
  final List<T> content;
  final ScrollController scrollController;
  final bool isMainScroll;

  const ScrollPaginationWidget({
    Key? key,
    required this.onLastPage,
    required this.fetchData,
    required this.itemBuilder,
    required this.increasePage,
    required this.totalElements,
    required this.content,
    required this.scrollController,
    required this.isMainScroll,
  }) : super(key: key);

  @override
  State<ScrollPaginationWidget<T>> createState() =>
      _ScrollPaginationWidgetState<T>();
}

class _ScrollPaginationWidgetState<T> extends State<ScrollPaginationWidget<T>> {
  bool _isLoading = false;
  bool _fetchAllowed = true;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_scrollListener);
    _fetchData();
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_scrollListener);
    widget.scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (widget.scrollController.position.pixels ==
        widget.scrollController.position.maxScrollExtent) {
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
          physics: widget.isMainScroll
              ? const AlwaysScrollableScrollPhysics()
              : const ClampingScrollPhysics(),
          shrinkWrap: !widget.isMainScroll,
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
              return widget.itemBuilder(widget.content[index], index);
            } else {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
          },
        ));
  }
}
