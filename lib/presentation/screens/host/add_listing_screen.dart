import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../providers/host_provider.dart';
import '../../widgets/common_widgets.dart';

class AddListingScreen extends StatefulWidget {
  const AddListingScreen({super.key});

  @override
  State<AddListingScreen> createState() => _AddListingScreenState();
}

class _AddListingScreenState extends State<AddListingScreen> {
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final host = context.watch<HostProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.lightGrey,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
          ),
        ),
        title: Text(
          'Add Listing (লিস্টিং যোগ করুন)',
          style: GoogleFonts.nunito(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.darkText,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress indicator
            _ProgressStep(
              currentStep: host.listingStep,
              totalSteps: 3,
              labels: const ['Photos', 'Details', 'Pricing'],
            ),
            const SizedBox(height: 32),

            // Step 1: Upload Photos
            if (host.listingStep == 1)
              _Step1Photos()
            // Step 2: Details
            else if (host.listingStep == 2)
              _Step2Details(
                nameController: _nameController,
                addressController: _addressController,
                descriptionController: _descriptionController,
                onFieldsChanged: (name, addr, desc) {
                  host.updateListingField(
                    name: name,
                    address: addr,
                    description: desc,
                  );
                },
              )
            // Step 3: Pricing
            else if (host.listingStep == 3)
              _Step3Pricing(
                priceController: _priceController,
                onPriceChanged: (price) {
                  host.updateListingField(hourPrice: price);
                },
              ),

            const SizedBox(height: 40),

            // Action buttons
            Row(
              children: [
                if (host.listingStep > 1)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: host.prevListingStep,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(32),
                        ),
                      ),
                      child: Text(
                        'Back',
                        style: GoogleFonts.nunito(
                          fontWeight: FontWeight.w700,
                          color: AppTheme.darkText,
                        ),
                      ),
                    ),
                  ),
                if (host.listingStep > 1) const SizedBox(width: 12),
                Expanded(
                  child: PrimaryButton(
                    text: host.listingStep < 3 ? 'Next →' : 'Submit Listing →',
                    isLoading: host.isLoading,
                    onTap: () {
                      if (host.listingStep < 3) {
                        host.nextListingStep();
                      } else {
                        host.submitListing().then((_) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'লিস্টিং সফলভাবে জমা দেওয়া হয়েছে!',
                                  style: GoogleFonts.notoSansBengali(),
                                ),
                                backgroundColor: AppTheme.success,
                              ),
                            );
                            Navigator.pop(context);
                          }
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
            if (host.listingStep > 1)
              Align(
                alignment: Alignment.center,
                child: TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text(
                          'Save as Draft?',
                          style: GoogleFonts.nunito(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        content: Text(
                          'আপনার লিস্টিং ড্রাফটে সংরক্ষণ করা হবে এবং আপনি পরে সম্পাদনা করতে পারবেন।',
                          style: GoogleFonts.notoSansBengali(),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: Text(
                              'Cancel',
                              style: GoogleFonts.nunito(
                                color: AppTheme.primary,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(ctx);
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Save Draft',
                              style: GoogleFonts.nunito(
                                color: AppTheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text(
                    'Save Draft',
                    style: GoogleFonts.nunito(
                      fontSize: 13,
                      color: AppTheme.greyText,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _ProgressStep extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final List<String> labels;

  const _ProgressStep({
    required this.currentStep,
    required this.totalSteps,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'PROGRESS',
              style: GoogleFonts.nunito(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppTheme.primary,
                letterSpacing: 1,
              ),
            ),
            Text(
              'Step $currentStep of $totalSteps',
              style: GoogleFonts.nunito(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: currentStep / totalSteps,
            minHeight: 6,
            backgroundColor: AppTheme.lightGrey,
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(labels.length, (i) {
            final isCompleted = i < currentStep;
            final isCurrent = i + 1 == currentStep;
            return Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isCompleted || isCurrent
                        ? AppTheme.primary
                        : AppTheme.lightGrey,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: isCompleted
                        ? const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 20,
                          )
                        : Text(
                            '${i + 1}',
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w700,
                              color: isCurrent
                                  ? Colors.white
                                  : AppTheme.greyText,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  labels[i],
                  style: GoogleFonts.nunito(
                    fontSize: 11,
                    fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                    color: isCurrent ? AppTheme.primary : AppTheme.greyText,
                  ),
                ),
              ],
            );
          }),
        ),
      ],
    );
  }
}

class _Step1Photos extends StatelessWidget {
  const _Step1Photos();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload Photos (ছবি আপলোড করুন)',
          style: GoogleFonts.notoSansBengali(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.darkNavy,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Add clear photos of your parking spot',
          style: GoogleFonts.nunito(fontSize: 13, color: AppTheme.greyText),
        ),
        const SizedBox(height: 24),
        GestureDetector(
          onTap: () {},
          child: Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppTheme.primary.withOpacity(0.3),
                width: 2,
                style: BorderStyle.solid,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryLight,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: AppTheme.primary,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Add clear photos',
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkText,
                  ),
                ),
                Text(
                  'পার্কিং স্পটের পরিষ্কার ছবি যোগ করুন',
                  style: GoogleFonts.notoSansBengali(
                    fontSize: 12,
                    color: AppTheme.greyText,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    minimumSize: const Size(0, 40),
                  ),
                  child: Text(
                    'Choose Files',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Step2Details extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController addressController;
  final TextEditingController descriptionController;
  final Function(String, String, String) onFieldsChanged;

  const _Step2Details({
    required this.nameController,
    required this.addressController,
    required this.descriptionController,
    required this.onFieldsChanged,
  });

  @override
  State<_Step2Details> createState() => _Step2DetailsState();
}

class _Step2DetailsState extends State<_Step2Details> {
  @override
  void initState() {
    super.initState();
    widget.nameController.addListener(_updateFields);
    widget.addressController.addListener(_updateFields);
    widget.descriptionController.addListener(_updateFields);
  }

  void _updateFields() {
    widget.onFieldsChanged(
      widget.nameController.text,
      widget.addressController.text,
      widget.descriptionController.text,
    );
  }

  @override
  void dispose() {
    widget.nameController.removeListener(_updateFields);
    widget.addressController.removeListener(_updateFields);
    widget.descriptionController.removeListener(_updateFields);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Spot Details (স্পটের বিবরণ)',
          style: GoogleFonts.notoSansBengali(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.darkNavy,
          ),
        ),
        const SizedBox(height: 24),
        _LabeledField(
          label: 'Spot Name (স্পটের নাম)',
          hint: 'e.g. Uttara Sector 4 Garage',
          controller: widget.nameController,
        ),
        const SizedBox(height: 16),
        _LabeledField(
          label: 'Address (ঠিকানা)',
          hint: 'Enter full address...',
          controller: widget.addressController,
          maxLines: 2,
        ),
        const SizedBox(height: 16),
        _LabeledField(
          label: 'Description (বর্ণনা)',
          hint: 'Security details, space dimensions, etc...',
          controller: widget.descriptionController,
          maxLines: 3,
        ),
      ],
    );
  }
}

class _Step3Pricing extends StatefulWidget {
  final TextEditingController priceController;
  final Function(double) onPriceChanged;

  const _Step3Pricing({
    required this.priceController,
    required this.onPriceChanged,
  });

  @override
  State<_Step3Pricing> createState() => _Step3PricingState();
}

class _Step3PricingState extends State<_Step3Pricing> {
  @override
  void initState() {
    super.initState();
    widget.priceController.addListener(_onPriceChanged);
  }

  void _onPriceChanged() {
    final price = double.tryParse(widget.priceController.text) ?? 0;
    widget.onPriceChanged(price);
  }

  @override
  void dispose() {
    widget.priceController.removeListener(_onPriceChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pricing Structure (মূল্য নির্ধারণ)',
          style: GoogleFonts.notoSansBengali(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.darkNavy,
          ),
        ),
        const SizedBox(height: 24),
        _LabeledField(
          label: 'Hour (ঘণ্টা)',
          hint: '0.00',
          controller: widget.priceController,
          suffix: 'Per Hour',
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }
}

class _LabeledField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final int maxLines;
  final String? suffix;
  final TextInputType keyboardType;

  const _LabeledField({
    required this.label,
    required this.hint,
    required this.controller,
    this.maxLines = 1,
    this.suffix,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.nunito(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.darkText,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            suffixText: suffix,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
          style: GoogleFonts.nunito(fontSize: 15),
        ),
      ],
    );
  }
}
