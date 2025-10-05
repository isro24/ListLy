import 'package:flutter/material.dart';
import 'package:listly/presentation/providers/items/item_form_provider.dart';
import 'package:listly/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'form_helper.dart';
import 'dart:io';
import 'package:flutter/services.dart';

void showFullscreenImage(BuildContext context, File imageFile) {
  final TransformationController controller = TransformationController();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.light,
    statusBarIconBrightness: Brightness.light,
  ));

  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close',
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondaryAnimation) {
      return GestureDetector(
        onTap: () {
          Navigator.of(context).pop();
        },
        child: Container(
          color: Colors.black45,
          alignment: Alignment.center,
          child: InteractiveViewer(
            transformationController: controller,
            panEnabled: true,
            scaleEnabled: true,
            minScale: 1.0,
            maxScale: 5.0,
            child: Image.file(
              imageFile,
              fit: BoxFit.contain,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      animation.addStatusListener((status) {
        if (status == AnimationStatus.dismissed) {
          SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: Colors.transparent,
            systemNavigationBarIconBrightness: Brightness.dark,
            statusBarIconBrightness: Brightness.dark,
          ));
        }
      });
      return FadeTransition(opacity: animation, child: child);
  });
}


class ImageSection extends StatelessWidget {
  const ImageSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FormSectionContainer(
      title: l10n.formSectionImages, 
      children: const [
        _ImagePickerInput(),
        SizedBox(height: 24), 
        _BannerImagePickerInput(),
      ],
    );
  }
}

class _ImagePickerInput extends StatelessWidget {
  const _ImagePickerInput();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ItemFormProvider>();
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.formFieldCoverImage,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        provider.selectedImage == null
            ? GestureDetector(
                onTap: () => context.read<ItemFormProvider>().pickImage(),
                child: Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 32,
                        color: Colors.grey,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.formFieldCoverImageHint,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              )
            : Stack(
                children: [
                  GestureDetector(
                    onTap: () => showFullscreenImage(context, provider.selectedImage!),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        provider.selectedImage!,
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: _buildRemoveButton(
                        () => context.read<ItemFormProvider>().removeImage()),
                  ),
                ],
              ),
      ],
    );
  }
}

class _BannerImagePickerInput extends StatelessWidget {
  const _BannerImagePickerInput();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ItemFormProvider>();
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.formFieldBannerImage,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        provider.selectedBannerImage == null
            ? GestureDetector(
                onTap: () => context.read<ItemFormProvider>().pickBannerImage(),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.add_photo_alternate_outlined,
                          size: 32,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.formFieldBannerImageHint,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : Stack(
                children: [
                  GestureDetector(
                    onTap: () =>
                        showFullscreenImage(context, provider.selectedBannerImage!),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        provider.selectedBannerImage!,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: _buildRemoveButton(
                        () => context.read<ItemFormProvider>().removeBannerImage()),
                  ),
                ],
              ),
      ],
    );
  }
}

Widget _buildRemoveButton(VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(6),
      decoration: const BoxDecoration(
        color: Colors.black54, 
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.close_rounded, color: Colors.white, size: 18),
    ),
  );
}