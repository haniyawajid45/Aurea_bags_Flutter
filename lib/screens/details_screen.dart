import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bag_provider.dart';
import '../providers/cart_provider.dart';
import '../models/bag.dart';
import '../screens/home_screen.dart'; // Import HomeScreen to access BrandTheme

class DetailsScreen extends StatefulWidget {
  @override
  _DetailsScreenState createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _detailsController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _detailsAnimation;
  late Animation<double> _backgroundAnimation;

  @override
  void initState() {
    super.initState();

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _detailsController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0),
      end: Offset(0, -0.25), // Reduced offset to -0.25
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeInOut,
    ));

    _detailsAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _detailsController,
      curve: Curves.easeOut,
    ));

    _backgroundAnimation = Tween<double>(
      begin: 1.0,
      end: 0.3,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeInOut,
    ));

    // Start animations
    Future.delayed(Duration(milliseconds: 300), () {
      _slideController.forward();
    });

    Future.delayed(Duration(milliseconds: 800), () {
      _detailsController.forward();
    });
  }

  @override
  void dispose() {
    _slideController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Safely access the arguments passed from the HomeScreen
    final Map<String, dynamic>? args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    // Extract the bagId from the arguments, with null check
    final String? bagId = args?['bagId'] as String?;

    // Check if bagId is null, handle the error appropriately
    if (bagId == null) {
      return Scaffold(
        appBar: AppBar(
            title:
                Text('Error', style: TextStyle(fontFamily: 'PlayfairDisplay'))),
        body: Center(
          child: Text('Bag ID not provided.',
              style: TextStyle(fontFamily: 'PlayfairDisplay')),
        ),
      );
    }

    final bag =
        Provider.of<BagProvider>(context, listen: false).findById(bagId);

    if (bag == null) {
      return Scaffold(
        appBar: AppBar(
            title:
                Text('Error', style: TextStyle(fontFamily: 'PlayfairDisplay'))),
        body: Center(
          child: Text('Bag not found.',
              style: TextStyle(fontFamily: 'PlayfairDisplay')),
        ),
      );
    }

    // Get the brand theme
    final brandTheme = BrandTheme.getTheme(bag.brand);

    return Scaffold(
      backgroundColor: const Color(0xFF2C1810), // Base color for theme
      body: Stack(
        children: [
          // Consistent background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF2C1810), // Rich Dark Brown
                  Color(0xFF4A3B32), // Deep Brown
                  Color(0xFF5E4A40), // Medium Brown
                ],
              ),
            ),
          ),

          // Back button
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          // Animated bag image
          AnimatedBuilder(
            animation: _slideAnimation,
            builder: (context, child) {
              return SlideTransition(
                position: _slideAnimation,
                child: Center(
                  child: Hero(
                    tag: 'bag-${bag.id}',
                    child: Container(
                      width: 250, // Increased size for better view
                      height: 250,
                      child: Image.asset(
                        bag.imageUrl,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          // Details panel
          AnimatedBuilder(
            animation: _detailsAnimation,
            builder: (context, child) {
              return Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: MediaQuery.of(context).size.height * 0.6,
                child: Transform.translate(
                  offset: Offset(0, (1 - _detailsAnimation.value) * 300),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: Offset(0, -5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(30),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Drag indicator
                            Center(
                              child: Container(
                                width: 50,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                            SizedBox(height: 30),

                            // Title and price
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        bag.name,
                                        style: TextStyle(
                                          fontFamily: 'PlayfairDisplay',
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        bag.brand,
                                        style: TextStyle(
                                          fontFamily: 'PlayfairDisplay',
                                          fontSize: 18,
                                          color: Colors.grey[600],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  '\$${bag.price.toStringAsFixed(0)}',
                                  style: TextStyle(
                                    fontFamily: 'PlayfairDisplay',
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: brandTheme
                                        .primaryColor, // Use brandTheme.primaryColor
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 30),

                            // Description
                            Text(
                              'Description',
                              style: TextStyle(
                                fontFamily: 'PlayfairDisplay',
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              bag.description,
                              style: TextStyle(
                                fontFamily: 'PlayfairDisplay',
                                fontSize: 16,
                                color: Colors.grey[700],
                                height: 1.5,
                              ),
                            ),

                            SizedBox(height: 30),

                            // Colors
                            Text(
                              'Available Colors',
                              style: TextStyle(
                                fontFamily: 'PlayfairDisplay',
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 15),
                            Row(
                              children: bag.colors.map((color) {
                                return Container(
                                  margin: EdgeInsets.only(right: 15),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[100],
                                    borderRadius: BorderRadius.circular(20),
                                    border:
                                        Border.all(color: Colors.grey[300]!),
                                  ),
                                  child: Text(
                                    color,
                                    style: TextStyle(
                                      fontFamily: 'PlayfairDisplay',
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),

                            SizedBox(height: 30),

                            // Add to cart button
                            SizedBox(
                              width: double.infinity,
                              height: 60,
                              child: Consumer<CartProvider>(
                                builder: (ctx, cart, ch) => ElevatedButton(
                                  onPressed: () {
                                    cart.addItem(
                                      bag.id,
                                      bag.name,
                                      bag.price,
                                      bag.imageUrl,
                                    );

                                    // Show success message
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            '${bag.name} added to cart!',
                                            style: TextStyle(
                                                fontFamily: 'PlayfairDisplay')),
                                        backgroundColor: brandTheme
                                            .primaryColor, // Use brandTheme.primaryColor
                                        duration: Duration(seconds: 2),
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: brandTheme
                                        .primaryColor, // Use brandTheme.primaryColor
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    elevation: 5,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.shopping_bag,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                      SizedBox(width: 12),
                                      Text(
                                        'Add to Cart',
                                        style: TextStyle(
                                          fontFamily: 'PlayfairDisplay',
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 10),

                            // Buy now button
                            SizedBox(
                              width: double.infinity,
                              height: 60,
                              child: OutlinedButton(
                                onPressed: () {
                                  // Handle buy now
                                  showDialog(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: Text('Purchase',
                                          style: TextStyle(
                                              fontFamily: 'PlayfairDisplay')),
                                      content: Text(
                                          'Proceed to checkout for ${bag.name}?',
                                          style: TextStyle(
                                              fontFamily: 'PlayfairDisplay')),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(ctx),
                                          child: Text('Cancel',
                                              style: TextStyle(
                                                  fontFamily:
                                                      'PlayfairDisplay')),
                                        ),
                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.pop(ctx);
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                    'Redirecting to checkout...',
                                                    style: TextStyle(
                                                        fontFamily:
                                                            'PlayfairDisplay')),
                                                backgroundColor:
                                                    brandTheme.primaryColor,
                                              ),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                brandTheme.primaryColor,
                                          ),
                                          child: Text('Buy Now',
                                              style: TextStyle(
                                                  fontFamily:
                                                      'PlayfairDisplay')),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(
                                    color: brandTheme.primaryColor,
                                    width: 2,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                child: Text(
                                  'Buy Now',
                                  style: TextStyle(
                                    fontFamily: 'PlayfairDisplay',
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: brandTheme.primaryColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
