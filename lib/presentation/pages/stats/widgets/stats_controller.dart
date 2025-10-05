import 'package:flutter/material.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';

class StatsController extends ChangeNotifier {
  final ItemProvider _itemProvider;
  final TypeProvider _typeProvider;
  final TickerProvider vsync; 

  bool isLoading = true;
  late AnimationController animationController;
  
  late Animation<double> summaryAnimation;
  late Animation<double> chart1Animation;
  late Animation<double> chart2Animation;
  late Animation<double> recentItemsAnimation;


  StatsController({
    required this.vsync, 
    required ItemProvider itemProvider,
    required TypeProvider typeProvider,
  })  : _itemProvider = itemProvider,
        _typeProvider = typeProvider;

  void init() {
    animationController = AnimationController(
      vsync: vsync, 
      duration: const Duration(milliseconds: 1800), 
    );

    summaryAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );
    
    chart1Animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.2, 0.6, curve: Curves.easeOut),
      ),
    );
    
    chart2Animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.4, 0.8, curve: Curves.easeOut),
      ),
    );

    recentItemsAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );
    
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.wait([
      _itemProvider.loadItems(),
      _typeProvider.loadTypes(),
    ]);

    isLoading = false;
    animationController.forward();
    
    notifyListeners();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }
}