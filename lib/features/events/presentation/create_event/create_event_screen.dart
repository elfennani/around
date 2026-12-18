import 'dart:typed_data';

import 'package:around/core/utils/show_snackbar_error.dart';
import 'package:around/core/widgets/logged_out_screen.dart';
import 'package:around/features/events/application/models/venue_selection.dart';
import 'package:around/features/events/presentation/create_event/create_event_viewmodel.dart';
import 'package:around/features/events/presentation/create_event/widgets/category_dropdown.dart';
import 'package:around/shared/models/category.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import 'widgets/form_section.dart';
import 'widgets/venue_form_section.dart';

class CreateEventScreen extends ConsumerWidget {
  const CreateEventScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(createEventViewModelProvider);
    final intl = AppLocalizations.of(context)!;

    return switch (state) {
      CreateEventStateForm() => CreateEventForm(),
      CreateEventStateUnauthenticated() => LoggedOutScreen(),
      CreateEventStateUploading(progress: final p, total: final t) =>
        CreateEventStatusScreen(
          status: "${intl.uploading_images_status} $p/$t",
          icon: Icons.file_upload_outlined,
        ),
      CreateEventStateSaving() => CreateEventStatusScreen(
        status: intl.saving_event_status,
      ),
      CreateEventStateSuccess() => CreateEventStatusScreen(
        status: intl.event_created_success,
        icon: Icons.check,
        pulsing: false,
        action: TextButton.icon(
          onPressed: context.pop,
          icon: Icon(Icons.arrow_back),
          label: Text(intl.done_button_label),
        ),
      ),
      CreateEventStateError(error: final err) => CreateEventStatusScreen(
        status: "${intl.failed_status}: $err",
        pulsing: false,
        action: TextButton.icon(
          onPressed: context.pop,
          icon: Icon(Icons.arrow_back),
          label: Text(intl.done_button_label),
        ),
      ),
    };
  }
}

class CreateEventStatusScreen extends StatefulWidget {
  const CreateEventStatusScreen({
    super.key,
    required this.status,
    this.pulsing = true,
    this.icon = Icons.save_outlined,
    this.action,
  });

  final String status;
  final bool pulsing;
  final IconData icon;
  final Widget? action;

  @override
  State<CreateEventStatusScreen> createState() =>
      _CreateEventStatusScreenState();
}

class _CreateEventStatusScreenState extends State<CreateEventStatusScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> scale;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    scale = Tween<double>(
      begin: 1.0,
      end: 2,
    ).chain(CurveTween(curve: Curves.easeOut)).animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final intl = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: .infinity,
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            spacing: 24,
            children: [
              Stack(
                alignment: .center,
                clipBehavior: .none,
                children: [
                  if (widget.pulsing)
                    Positioned(
                      child: ScaleTransition(
                        scale: scale,
                        child: ValueListenableBuilder(
                          valueListenable: scale,
                          builder: (context, value, child) {
                            return Opacity(
                              opacity: 1 - (value - 1),
                              child: Container(
                                width: 128,
                                height: 128,
                                decoration: BoxDecoration(
                                  borderRadius: .circular(999),
                                  color: theme.colorScheme.primaryContainer
                                      .withValues(alpha: 0.3),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  Container(
                    width: 128,
                    height: 128,
                    alignment: .center,
                    decoration: BoxDecoration(
                      borderRadius: .circular(999),
                      color: widget.pulsing
                          ? theme.colorScheme.primaryContainer
                          : theme.colorScheme.surfaceContainer,
                    ),
                    child: Icon(
                      widget.icon,
                      size: 64,
                      color: widget.pulsing
                          ? theme.colorScheme.onPrimaryContainer
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Text(widget.status, style: theme.textTheme.titleLarge),

              if (widget.action != null) widget.action!,
            ],
          ),
        ),
      ),
    );
  }
}

class CreateEventForm extends ConsumerStatefulWidget {
  const CreateEventForm({super.key});

  @override
  ConsumerState<CreateEventForm> createState() => _CreateEventFormState();
}

class _CreateEventFormState extends ConsumerState<CreateEventForm> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController websiteController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    titleController.dispose();
    descriptionController.dispose();
    dateController.dispose();
    timeController.dispose();
    priceController.dispose();
    websiteController.dispose();
  }

  List<Uint8List> images = List.empty();
  VenueSelection venueSelection = VenueSelectionExisting();
  Category? category;

  Future<void> pickImages() async {
    final picker = ImagePicker();
    final List<XFile> picked = await picker.pickMultiImage(
      limit: 10 - images.length,
    );
    List<Uint8List> pickedBytes = [];

    for (final image in picked) {
      pickedBytes.add(await image.readAsBytes());
    }

    setState(() {
      images += pickedBytes;
    });
  }

  Future<void> submit(BuildContext context) async {
    final intl = AppLocalizations.of(context)!;

    if (images.isEmpty) {
      showSnackBarError(context, intl.image_required);
      return;
    }

    if (titleController.text.trim().isEmpty) {
      showSnackBarError(context, intl.title_required);
      return;
    }

    if (descriptionController.text.trim().isEmpty) {
      showSnackBarError(context, intl.description_required);
      return;
    }

    if (int.tryParse(priceController.text) == null) {
      showSnackBarError(context, intl.invalid_price);
      return;
    }

    if (websiteController.text.trim().isEmpty) {
      showSnackBarError(context, intl.website_required);
      return;
    }

    if (Uri.tryParse(websiteController.text.trim()) == null) {
      showSnackBarError(context, intl.website_invalid);
      return;
    }

    if (venueSelection is VenueSelectionExisting &&
        (venueSelection as VenueSelectionExisting).venue == null) {
      showSnackBarError(context, intl.event_venue_required);
      return;
    }

    if (venueSelection is VenueSelectionProposal) {
      final venue = (venueSelection as VenueSelectionProposal);

      if (venue.city == null) {
        showSnackBarError(context, intl.venue_city_required);
        return;
      }

      if (venue.nameController.text.trim().isEmpty) {
        showSnackBarError(context, intl.venue_name_required);
        return;
      }

      if (venue.addressController.text.trim().isEmpty) {
        showSnackBarError(context, intl.venue_address_required);
        return;
      }

      if (venue.latitude == null || venue.longitude == null) {
        showSnackBarError(context, intl.venue_location_required);
        return;
      }
    }

    if (dateController.text.trim().isEmpty ||
        timeController.text.trim().isEmpty) {
      showSnackBarError(context, intl.date_time_required);
      return;
    }

    List<int> dateSplit = dateController.text
        .split("/")
        .map((item) => int.parse(item))
        .toList();
    List<int> timeSplit = timeController.text
        .split(":")
        .map((item) => int.parse(item))
        .toList();

    final startsAt = DateTime(
      dateSplit[2],
      dateSplit[1],
      dateSplit[0],
      timeSplit[0],
      timeSplit[1],
    );

    if (startsAt.isBefore(.now())) {
      showSnackBarError(context, intl.date_time_past);
      return;
    }

    await ref
        .read(createEventViewModelProvider.notifier)
        .submit(
          imagesData: images,
          title: titleController.text,
          description: descriptionController.text,
          category: category!,
          price: int.parse(priceController.text),
          website: websiteController.text,
          startsAt: startsAt,
          venueSelection: venueSelection,
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final intl = AppLocalizations.of(context)!;

    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              spacing: 32,
              children: [
                Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    Transform.translate(
                      offset: Offset(-16, 0),
                      child: Align(
                        alignment: .topStart,
                        child: IconButton(
                          onPressed: context.pop,
                          icon: Icon(
                            Icons.arrow_back,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                    Container(height: 8),
                    Text(
                      intl.create_event_screen_title,
                      style: theme.textTheme.headlineLarge?.copyWith(),
                    ),
                  ],
                ),

                FormSection(
                  title: Text(intl.basic_info_section),
                  description: Text((intl.basic_info_section_description)),
                  children: [
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          crossAxisAlignment: .center,
                          children: [
                            Text(
                              intl.photos_label,
                              style: theme.textTheme.labelLarge?.copyWith(
                                height: 1,
                              ),
                            ),
                            Text(
                              "${images.length} / 10",
                              style: theme.textTheme.labelSmall?.copyWith(
                                height: 1,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        SingleChildScrollView(
                          scrollDirection: .horizontal,
                          clipBehavior: .none,
                          child: Row(
                            spacing: 8,
                            children: [
                              Opacity(
                                opacity: images.length == 10 ? 0.33 : 1,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: BoxBorder.all(
                                      color: theme.colorScheme.outline,
                                    ),
                                  ),
                                  child: InkWell(
                                    onTap: images.length == 10
                                        ? null
                                        : pickImages,
                                    borderRadius: BorderRadius.circular(8),
                                    child: SizedBox(
                                      width: 80,
                                      height: 96,
                                      child: Column(
                                        crossAxisAlignment: .center,
                                        mainAxisAlignment: .center,
                                        spacing: 8,
                                        children: [
                                          Icon(
                                            Icons.image_outlined,
                                            color: theme.colorScheme.onSurface,
                                          ),
                                          Text(
                                            intl.upload_label,
                                            style: theme.textTheme.labelMedium
                                                ?.copyWith(
                                                  color: theme
                                                      .colorScheme
                                                      .onSurface,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              for (final entry in images.asMap().entries)
                                _PickedImage(
                                  image: entry.value,
                                  onRemove: () {
                                    setState(() {
                                      images.removeAt(entry.key);
                                    });
                                  },
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          crossAxisAlignment: .center,
                          children: [
                            Text(
                              intl.event_title_label,
                              style: theme.textTheme.labelLarge?.copyWith(
                                height: 1,
                              ),
                            ),
                            ValueListenableBuilder<TextEditingValue>(
                              valueListenable: titleController,
                              builder: (context, value, child) {
                                return Text(
                                  '${value.text.length} / 80',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    height: 1,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        TextFormField(
                          style: theme.textTheme.bodyMedium,
                          maxLength: 80,
                          controller: titleController,
                          decoration: InputDecoration(
                            hintText: intl.event_title_placeholder,
                            counterText: "",
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Text(
                          intl.price_label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            height: 1,
                          ),
                        ),
                        TextFormField(
                          style: theme.textTheme.bodyMedium,
                          controller: priceController,
                          keyboardType: .numberWithOptions(
                            signed: false,
                            decimal: false,
                          ),
                          decoration: InputDecoration(
                            hintText: intl.price_placeholder,
                            suffixText: "MAD",
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Text(
                          intl.website_label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            height: 1,
                          ),
                        ),
                        TextFormField(
                          style: theme.textTheme.bodyMedium,
                          keyboardType: .url,
                          controller: websiteController,
                          decoration: InputDecoration(
                            hintText: "www.example.com",
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Text(
                          intl.category_label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            height: 1,
                          ),
                        ),
                        CategoryDropdown(
                          onChange: (cat) => setState(() {
                            category = cat;
                          }),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          crossAxisAlignment: .center,
                          children: [
                            Text(
                              intl.event_description_label,
                              style: theme.textTheme.labelLarge?.copyWith(
                                height: 1,
                              ),
                            ),
                            ValueListenableBuilder<TextEditingValue>(
                              valueListenable: descriptionController,
                              builder: (context, value, child) {
                                return Text(
                                  '${value.text.length} / 500',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    height: 1,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        TextFormField(
                          style: theme.textTheme.bodyMedium,
                          minLines: 6,
                          maxLines: 6,
                          maxLength: 500,
                          controller: descriptionController,
                          decoration: InputDecoration(
                            hintText: intl.event_description_placeholder,
                            counterText: "",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                FormSection(
                  title: Text(intl.date_time_section),
                  description: Text(intl.date_time_description),
                  children: [
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Text(
                          intl.date_label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            height: 1,
                          ),
                        ),
                        TextFormField(
                          readOnly: true,
                          controller: dateController,
                          style: theme.textTheme.bodyMedium,
                          decoration: InputDecoration(
                            hintText: intl.date_placeholder,
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          onTap: () async {
                            DateTime initialDate = DateTime.now();

                            if (dateController.text.isNotEmpty) {
                              List<int> split = dateController.text
                                  .split("/")
                                  .map((item) => int.parse(item))
                                  .toList();

                              initialDate = DateTime(
                                split[2],
                                split[1],
                                split[0],
                              );
                            }

                            final date = await showDatePicker(
                              context: context,
                              initialDate: initialDate,
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2037),
                            );

                            if (date != null) {
                              dateController.text =
                                  '${date.day}/${date.month}/${date.year}';
                            }
                          },
                        ),
                      ],
                    ),

                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Text(
                          intl.time_label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            height: 1,
                          ),
                        ),
                        TextFormField(
                          readOnly: true,
                          style: theme.textTheme.bodyMedium,
                          controller: timeController,
                          decoration: InputDecoration(
                            hintText: intl.time_placeholder,
                            suffixIcon: Icon(Icons.watch_later_outlined),
                          ),
                          onTap: () async {
                            final time = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );

                            if (time != null) {
                              timeController.text =
                                  '${time.hour.toString().padLeft(2, "0")}:${time.minute.toString().padLeft(2, "0")}';
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),

                VenueFormSection(
                  value: venueSelection,
                  onChange: (newSel) => setState(() {
                    venueSelection = newSel;
                  }),
                ),

                SizedBox(
                  width: .infinity,
                  height: 60,
                  child: FilledButton(
                    style: ButtonStyle(),
                    onPressed: () => submit(context),
                    child: Row(
                      mainAxisAlignment: .center,
                      crossAxisAlignment: .center,
                      spacing: 8,
                      children: [
                        Icon(Icons.add, size: 24),
                        Text(
                          intl.create_event_button_label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontSize: 16,
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PickedImage extends StatelessWidget {
  const _PickedImage({super.key, required this.image, this.onRemove});

  final Uint8List image;
  final Function()? onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      clipBehavior: .none,
      children: [
        SizedBox(
          width: 80,
          height: 96,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: BoxBorder.all(color: theme.colorScheme.outline),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(image, fit: .cover),
            ),
          ),
        ),
        Positioned(
          top: -6,
          right: -6,
          child: SizedBox(
            child: Material(
              color: theme.colorScheme.background,
              borderRadius: BorderRadius.circular(999),
              elevation: 4,
              shadowColor: Colors.black.withValues(alpha: 0.12),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  border: BoxBorder.all(
                    width: 1,
                    color: theme.colorScheme.primary,
                  ),
                ),
                child: InkWell(
                  onTap: onRemove,
                  borderRadius: BorderRadius.circular(999),
                  splashColor: theme.colorScheme.primary.withValues(
                    alpha: 0.12,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Icon(
                      Icons.close,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
