import 'package:flutter/material.dart';

/// Carousel Controller untuk API eksternal
class CarouselController {
  _CarouselState? _state;

  void attach(_CarouselState state) {
    _state = state;
  }

  void scrollNext() {
    _state?._scrollNext();
  }

  void scrollPrev() {
    _state?._scrollPrev();
  }

  bool get canScrollNext => _state?._canScrollNext ?? false;
  bool get canScrollPrev => _state?._canScrollPrev ?? false;
}

enum CarouselOrientation { horizontal, vertical }

class Carousel extends StatefulWidget {
  final List<Widget> children;
  final CarouselOrientation orientation;
  final CarouselController? controller;
  final double viewportFraction;

  const Carousel({
    super.key,
    required this.children,
    this.orientation = CarouselOrientation.horizontal,
    this.controller,
    this.viewportFraction = 1.0,
  });

  @override
  State<Carousel> createState() => _CarouselState();
}

class _CarouselState extends State<Carousel> {
  late final PageController _pageController;
  int _currentPage = 0;

  bool _canScrollNext = true;
  bool _canScrollPrev = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: widget.viewportFraction);
    widget.controller?.attach(this);
    _updateScrollStatus();
  }

  void _scrollNext() {
    if (_currentPage < widget.children.length - 1) {
      _currentPage++;
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      _updateScrollStatus();
    }
  }

  void _scrollPrev() {
    if (_currentPage > 0) {
      _currentPage--;
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      _updateScrollStatus();
    }
  }

  void _updateScrollStatus() {
    setState(() {
      _canScrollPrev = _currentPage > 0;
      _canScrollNext = _currentPage < widget.children.length - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView(
          controller: _pageController,
          scrollDirection: widget.orientation == CarouselOrientation.horizontal
              ? Axis.horizontal
              : Axis.vertical,
          onPageChanged: (index) {
            _currentPage = index;
            _updateScrollStatus();
          },
          children: widget.children,
        ),
        // Prev button
        if (_canScrollPrev)
          Positioned(
            left: 12,
            top: 0,
            bottom: 0,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: _scrollPrev,
            ),
          ),
        // Next button
        if (_canScrollNext)
          Positioned(
            right: 12,
            top: 0,
            bottom: 0,
            child: IconButton(
              icon: const Icon(Icons.arrow_forward_ios),
              onPressed: _scrollNext,
            ),
          ),
      ],
    );
  }
}
