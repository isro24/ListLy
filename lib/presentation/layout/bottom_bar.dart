import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:listly/core/constants/colors.dart';
import 'package:listly/core/utils/confirm_delete_dialog.dart';
import 'package:listly/core/utils/custome_snackbar.dart';
import 'package:listly/core/utils/show_dialog_with_transparent_navbar.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/ui/scaffold_provider.dart';
import 'package:listly/presentation/providers/ui/selection_provider.dart';
import 'package:provider/provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';

class BottomBar extends StatefulWidget {
  final Widget child;
  const BottomBar({super.key, required this.child});
 
  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isPinPressed = false;
  bool _isUnpinPressed = false;
  bool _isDeletePressed = false;

  @override
  Widget build(BuildContext context) {
    final selectionProvider = context.watch<SelectionProvider>();
    final scaffoldProvider = context.watch<ScaffoldProvider>();

    final bottomBar = selectionProvider.inSelectionMode
        ? _buildSelectionBottomBar(context)
        : _buildDefaultBottomNavBar(context);

    return Scaffold(
      key: _scaffoldKey,
      appBar: scaffoldProvider.appBar,
      body: widget.child,
      bottomNavigationBar: bottomBar,
    );
  }

  int _calculateCurrentIndex() {
    final String location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/stats')) return 1;
    if (location.startsWith('/settings')) return 2;
    return 0;
  }

  void _onItemTapped(int index) {
    context.read<SelectionProvider>().clearSelection();
    switch (index) {
      case 0: context.go("/home"); break;
      case 1: context.go("/stats"); break;
      case 2: context.go("/settings"); break;
    }
  }

  Widget _buildSelectionBottomBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final selectionProvider = context.read<SelectionProvider>();
    final itemProvider = context.watch<ItemProvider>();
    final selectedCount = selectionProvider.selectedItems.length;

    final selectedItems = itemProvider.items
        .where((item) => selectionProvider.selectedItems.contains(item.id))
        .toList();

    final bool canPin = selectedItems.any((item) => !item.isPinned);
    final bool canUnpin = selectedItems.any((item) => item.isPinned);

    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      height: kBottomNavigationBarHeight + MediaQuery.of(context).padding.bottom,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          if (canPin)
            _buildAnimatedActionButton(
              isPressed: _isPinPressed,
              onPressed: () {
                if (selectedCount > 0) {
                  selectionProvider.performPinAction(context, pin: true);
                }
              },
              onTapDown: () => setState(() => _isPinPressed = true),
              onTapUp: () => setState(() => _isPinPressed = false),
              onTapCancel: () => setState(() => _isPinPressed = false),
              icon: const Icon(Icons.push_pin_outlined, color: AppColors.blue, size: 20),
              label: Text(
                l10n.globalPin,
                style: const TextStyle(color: AppColors.blue, fontSize: 10, fontWeight: FontWeight.w500),
              ),
            ),

          if (canUnpin)
            _buildAnimatedActionButton(
              isPressed: _isUnpinPressed,
              onPressed: () {
                if (selectedCount > 0) {
                  selectionProvider.performPinAction(context, pin: false);
                }
              },
              onTapDown: () => setState(() => _isUnpinPressed = true),
              onTapUp: () => setState(() => _isUnpinPressed = false),
              onTapCancel: () => setState(() => _isUnpinPressed = false),
              icon: const Icon(Icons.push_pin, color: AppColors.blue, size: 20),
              label: Text(
                l10n.globalUnpin,
                style: const TextStyle(color: AppColors.blue, fontSize: 10, fontWeight: FontWeight.w500),
              ),
            ),

          _buildAnimatedActionButton(
            isPressed: _isDeletePressed,
            onPressed: () async {
              if (selectedCount == 0) return;

              final scaffoldContext = _scaffoldKey.currentContext;
              if (scaffoldContext == null) return;

              final bool? didConfirm = await showDialogWithTransparentNavBar<bool>(
                context: scaffoldContext,
                builder: (_) => ConfirmDeleteDialog(
                  title: l10n.confirmDeleteTitle,
                  message: l10n.confirmDeleteSelectedItems(selectedCount),
                ),
              );
              if (didConfirm == true && mounted) {
                final deletedCount = await selectionProvider.performDeleteSelectedItems(scaffoldContext);
                
                if (mounted && deletedCount > 0) {
                  showAppSnackBar(
                    context: scaffoldContext,
                    message: l10n.snackbarCountDeleteSuccess(deletedCount),
                    type: SnackBarType.success,
                    bottomOffset: kBottomNavigationBarHeight + MediaQuery.of(context).padding.bottom + 9,
                  );
                }
              }
            },
            onTapDown: () => setState(() => _isDeletePressed = true),
            onTapUp: () => setState(() => _isDeletePressed = false),
            onTapCancel: () => setState(() => _isDeletePressed = false),
            icon: Icon(Icons.delete_outline, color: Colors.red[700], size: 20),
            label: Text(
              l10n.globalDelete,
              style: TextStyle(color: Colors.red[700], fontSize: 10, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedActionButton({
    required bool isPressed,
    required VoidCallback onPressed,
    required VoidCallback onTapDown,
    required VoidCallback onTapUp,
    required VoidCallback onTapCancel,
    required Widget icon,
    required Widget label,
  }) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 150),
      scale: isPressed ? 0.92 : 1.0,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: isPressed ? _getButtonColor(icon).withAlpha(20) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: isPressed 
              ? Border.all(color: _getButtonColor(icon).withAlpha(60), width: 1.5)
              : Border.all(color: Colors.transparent, width: 0),
        ),
        child: InkWell(
          onTap: onPressed,
          onTapDown: (_) => onTapDown(),
          onTapUp: (_) => onTapUp(),
          onTapCancel: onTapCancel,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                icon,
                const SizedBox(height: 2),
                label,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getButtonColor(Widget iconWidget) {
    if (iconWidget is Icon) {
      return iconWidget.color ?? AppColors.blue;
    }
    return AppColors.blue;
  }
  
  Widget _buildDefaultBottomNavBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container( 
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
        ),
        child: BottomNavigationBar(
          currentIndex: _calculateCurrentIndex(),
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent, 
          elevation: 0, 
          selectedItemColor: AppColors.blue,
          unselectedItemColor: AppColors.grey500,
          items: [
            BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined),
                label: l10n.homePage),
            BottomNavigationBarItem(
                icon: const Icon(Icons.analytics_outlined),
                label: l10n.statsTitle),
            BottomNavigationBarItem(
                icon: const Icon(Icons.settings_outlined),
                label: l10n.settingsTitle),
          ],
        ),
      ),
    );
  }
}