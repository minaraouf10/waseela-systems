import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:waseela_systems/features/systems/domain/entities/system_category.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_cubit.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_state.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _urlController = TextEditingController();
  final _imageController = TextEditingController();
  List<String> _selectedCategoryIds = [];

  Future<void> _pickAndUploadImage(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true,
    );
    if (result == null || result.files.isEmpty) {
      return;
    }
    if (!context.mounted) {
      return;
    }
    final file = result.files.first;
    final bytes = file.bytes;
    if (bytes == null || bytes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not read selected image.')),
      );
      return;
    }
    if (!context.mounted) {
      return;
    }
    await context.read<SystemsCubit>().uploadImageFromDevice(
      bytes: bytes,
      fileName: file.name,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _urlController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  Future<void> _submit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (_selectedCategoryIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one category.')),
      );
      return;
    }
    await context.read<SystemsCubit>().addNewSystem(
      name: _nameController.text,
      description: _descriptionController.text,
      url: _urlController.text,
      imageUrl: _imageController.text,
      categoryId: _selectedCategoryIds.join(','),
    );
    if (!mounted) {
      return;
    }
    _formKey.currentState?.reset();
    _nameController.clear();
    _descriptionController.clear();
    _urlController.clear();
    _imageController.clear();
    setState(() {
      _selectedCategoryIds = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mini Dashboard')),
      body: BlocConsumer<SystemsCubit, SystemsState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
            context.read<SystemsCubit>().clearMessages();
          } else if (state.successMessage != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
            context.read<SystemsCubit>().clearMessages();
          }
          if (state.uploadedImageUrl != null) {
            _imageController.text = state.uploadedImageUrl!;
          }
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Add New System Card',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'System Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'System name is required'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Short Description',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Description is required'
                      : null,
                ),
                const SizedBox(height: 12),
                FormField<List<String>>(
                  initialValue: _selectedCategoryIds,
                  validator: (value) {
                    if (_selectedCategoryIds.isEmpty) {
                      return 'Category is required';
                    }
                    return null;
                  },
                  builder: (formFieldState) {
                    final selectedNames = state.categories
                        .where((cat) => _selectedCategoryIds.contains(cat.id))
                        .map((cat) => cat.name)
                        .join(', ');

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: formFieldState.hasError
                                  ? Colors.red
                                  : Colors.grey,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: ExpansionTile(
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'System Categories',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  selectedNames.isEmpty
                                      ? 'Select categories...'
                                      : selectedNames,
                                  style: TextStyle(
                                    color: selectedNames.isEmpty
                                        ? Colors.grey.shade600
                                        : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            children: state.categories
                                .where((cat) => cat.id != 'all')
                                .map(
                                  (category) => CheckboxListTile(
                                title: Text(category.name),
                                value: _selectedCategoryIds.contains(category.id),
                                controlAffinity:
                                ListTileControlAffinity.leading,
                                onChanged: (bool? checked) {
                                  setState(() {
                                    if (checked == true) {
                                      if (!_selectedCategoryIds
                                          .contains(category.id)) {
                                        _selectedCategoryIds.add(category.id);
                                      }
                                    } else {
                                      _selectedCategoryIds.remove(category.id);
                                    }
                                  });

                                  formFieldState.didChange(
                                    _selectedCategoryIds,
                                  );
                                },
                              ),
                            )
                                .toList(),
                          ),
                        ),
                        if (formFieldState.hasError)
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 12,
                              top: 8,
                            ),
                            child: Text(
                              formFieldState.errorText!,
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 12,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _urlController,
                  decoration: const InputDecoration(
                    labelText: 'System Link',
                    hintText: 'https://example.com',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final parsed = Uri.tryParse(value ?? '');
                    if (parsed == null || !parsed.hasScheme) {
                      return 'Valid link is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _imageController,
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'Image URL (uploaded from device)',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final parsed = Uri.tryParse(value ?? '');
                    if (parsed == null || !parsed.hasScheme) {
                      return 'Valid image URL is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: state.uploadingImage
                      ? null
                      : () => _pickAndUploadImage(context),
                  icon: state.uploadingImage
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.upload_file),
                  label: Text(
                    state.uploadingImage
                        ? 'Uploading image...'
                        : 'Choose Image From Device',
                  ),
                ),
                if (_imageController.text.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      _imageController.text,
                      height: 140,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 140,
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: const Text('Image preview unavailable'),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: state.submitting ? null : () => _submit(context),
                  icon: state.submitting
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.add),
                  label: const Text('Add Card'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _MultiSelectCategoryDialog extends StatefulWidget {
  const _MultiSelectCategoryDialog({
    required this.categories,
    required this.initialSelectedIds,
  });

  final List<SystemCategory> categories;
  final List<String> initialSelectedIds;

  @override
  State<_MultiSelectCategoryDialog> createState() => _MultiSelectCategoryDialogState();
}

class _MultiSelectCategoryDialogState extends State<_MultiSelectCategoryDialog> {
  late List<String> _tempSelectedIds;

  @override
  void initState() {
    super.initState();
    _tempSelectedIds = List.from(widget.initialSelectedIds);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Select Categories'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: widget.categories.map((category) {
            final isChecked = _tempSelectedIds.contains(category.id);
            return CheckboxListTile(
              title: Text(category.name),
              value: isChecked,
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (bool? checked) {
                setState(() {
                  if (checked == true) {
                    _tempSelectedIds.add(category.id);
                  } else {
                    _tempSelectedIds.remove(category.id);
                  }
                });
              },
            );
          }).toList(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_tempSelectedIds),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
