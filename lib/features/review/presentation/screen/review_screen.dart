
import 'package:code/core/util/helper_method.dart';
import 'package:code/features/my_order/data/model/order_item_model.dart';
import 'package:code/features/review/presentation/bloc/review_bloc.dart';
import 'package:code/features/review/presentation/bloc/review_event.dart';
import 'package:code/features/review/presentation/bloc/review_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewScreen extends StatefulWidget {
  final OrderItemModel product;
  final String userId;

  const ReviewScreen({
    super.key,
    required this.product,
    required this.userId,
  });

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  bool isLoading = false;

  double selectedRating = 0;

  final TextEditingController _reviewController =
  TextEditingController();

  static const Color primaryColor = Color(0xFFFF6B35);

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  void _submitReview() {
    if (selectedRating == 0) {
      HelperMethod.show_toast('Please select a rating');
      return;
    }

    if (_reviewController.text.trim().isEmpty) {
      HelperMethod.show_toast('Please write your review');
      return;
    }

    context.read<ReviewBloc>().add(
      AddReviewEvent(
        userId: widget.userId,
        productId: widget.product.productId,
        productName: widget.product.name,
        rating: selectedRating,
        comment: _reviewController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocListener<ReviewBloc, ReviewState>(
      listener: (context, state) {
        if (state is LoadingReviewState) {
          setState(() {
            isLoading = true;
          });
        }

        if (state is SuccessReviewState) {
          setState(() {
            isLoading = false;
            selectedRating = 0;
            _reviewController.clear();
          });

          Navigator.pop(context);

          HelperMethod.show_toast(
            'Review submitted successfully',
          );
        }

        if (state is ReviewErrorState) {
          setState(() {
            isLoading = false;
          });

          HelperMethod.show_toast(state.messag);
        }
      },

      child: Scaffold(
        appBar: AppBar(
          title: const Text('Write a Review'),
          centerTitle: true,
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Product Information
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      widget.product.image,
                      height: 85,
                      width: 85,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 85,
                          width: 85,
                          color: colorScheme.surfaceContainerHighest,
                          child: const Icon(Icons.fastfood),
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Text(
                      widget.product.name,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Rating Heading
              const Center(
                child: Text(
                  'How was your food?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Star Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    onPressed: isLoading
                        ? null
                        : () {
                      setState(() {
                        selectedRating = index + 1.0;
                      });
                    },

                    icon: Icon(
                      index < selectedRating
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: primaryColor,
                      size: 38,
                    ),
                  );
                }),
              ),

              Center(
                child: Text(
                  selectedRating == 0
                      ? 'Select your rating'
                      : '${selectedRating.toInt()} out of 5 stars',

                  style: TextStyle(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Review Heading
              const Text(
                'Write your review',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // Review TextField
              TextField(
                controller: _reviewController,
                maxLines: 5,
                enabled: !isLoading,

                decoration: InputDecoration(
                  hintText: 'Share your experience with this food...',
                  filled: true,
                  fillColor: colorScheme.surfaceContainerHighest
                      .withOpacity(0.3),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: colorScheme.outlineVariant,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  onPressed: isLoading ? null : _submitReview,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: isLoading
                      ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                      : const Text(
                    'Submit Review',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
