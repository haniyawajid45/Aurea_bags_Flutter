//HOME_SCREEN.DART:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:lace_up_bags/providers/bag_provider.dart';
import 'package:lace_up_bags/providers/cart_provider.dart';
import 'package:lace_up_bags/models/bag.dart';
import 'dart:math' as math;

/// A centralized helper class to manage brand-specific color themes.
class BrandTheme {
  final List<Color> gradient;
  final Color primaryColor;

  const BrandTheme({required this.gradient, required this.primaryColor});

  // Defines the rustic and muted color palettes for each brand.
  static final Map<String, BrandTheme> _themes = {
    'Louis Vuitton': BrandTheme(
      primaryColor: const Color(0xFFB58356),
      gradient: const [
        Color(0xFF966B4E),
        Color(0xFF7A543C),
        Color(0xFF5E402D),
        Color(0xFF402B1F),
      ],
    ),
    'Chanel': BrandTheme(
      primaryColor: const Color(0xFF7A6A62),
      gradient: const [
        Color(0xFF4B3F3A),
        Color(0xFF7A6A62),
        Color(0xFFA4978A),
        Color(0xFFD9CFC4),
      ],
    ),
    'Hermès': BrandTheme(
      primaryColor: const Color(0xFFB37455),
      gradient: const [
        Color(0xFFC47A46),
        Color(0xFFAA683A),
        Color(0xFF824D23),
        Color(0xFF5A3619),
      ],
    ),
    'Coach': BrandTheme(
      primaryColor: const Color(0xFF8D6E63),
      gradient: const [
        Color(0xFF8B5E3C),
        Color(0xFF704C2A),
        Color(0xFF5C3B22),
        Color(0xFF3F2C1D),
      ],
    ),
    'Prada': BrandTheme(
      primaryColor: const Color(0xFF8A7F72),
      gradient: const [
        Color(0xFF6C6A5E),
        Color(0xFF8A7F72),
        Color(0xFFAFA497),
        Color(0xFF776B5F),
      ],
    ),
    'Charles & Keith': BrandTheme(
      primaryColor: const Color(0xFF8D7B6D),
      gradient: const [
        Color(0xFFBCAFA2),
        Color(0xFFA8988A),
        Color(0xFF8D7B6D),
        Color(0xFF726255)
      ],
    ),
    // Corrected Theme: A deep, rustic walnut/espresso brown theme.
    'Gucci': BrandTheme(
      primaryColor: const Color(0xFF6F5B4B),
      gradient: const [
        Color(0xFF8D7A6B),
        Color(0xFF6F5B4B),
        Color(0xFF544336),
        Color(0xFF403329),
      ],
    ),
    'Michael Kors': BrandTheme(
      primaryColor: const Color(0xFF57463D),
      gradient: const [
        Color(0xFF3A2F28),
        Color(0xFF57463D),
        Color(0xFF7B6356),
        Color(0xFFA59083),
      ],
    ),
    'All': BrandTheme(
      primaryColor: const Color(0xFFA89A73),
      gradient: const [Color(0xFFC0B283), Color(0xFFA89A73), Color(0xFFE0D6C1)],
    ),
    'Default': BrandTheme(
      primaryColor: Colors.grey.shade600,
      gradient: [
        Colors.grey.shade400,
        Colors.grey.shade600,
        Colors.grey.shade800,
        Colors.grey.shade500
      ],
    ),
  };

  /// Retrieves the theme for a given brand, falling back to a default if not found.
  static BrandTheme getTheme(String brand) {
    return _themes[brand] ?? _themes['Default']!;
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  String selectedCategory = 'All';
  final PageController _pageController = PageController(viewportFraction: 0.75);
  int currentPageIndex = 0;
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  final TextEditingController _searchController = TextEditingController();
  List<Bag> _filteredBags = [];
  bool _isSearching = false;

  final List<String> categories = [
    'All',
    'Louis Vuitton',
    'Chanel',
    'Hermès',
    'Coach',
    'Prada',
    'Charles & Keith',
    'Gucci',
    'Michael Kors'
  ];

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _shimmerAnimation = Tween<double>(
      begin: -1.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: _shimmerController,
      curve: Curves.easeInOut,
    ));

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _shimmerController.repeat();
    _pulseController.repeat(reverse: true);

    _searchController.addListener(_onSearchChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bagProvider = Provider.of<BagProvider>(context, listen: false);
    _filteredBags = bagProvider.allBags;
  }

  void _onSearchChanged() {
    final bagProvider = Provider.of<BagProvider>(context, listen: false);
    _filterBags(_searchController.text, bagProvider);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _pageController.dispose();
    _shimmerController.dispose();
    _pulseController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _filterBags(String query, BagProvider bagProvider) {
    if (mounted) {
      setState(() {
        if (query.isEmpty) {
          _filteredBags = bagProvider.allBags;
        } else {
          _filteredBags = bagProvider.allBags
              .where((bag) =>
                  bag.name.toLowerCase().contains(query.toLowerCase()) ||
                  bag.brand.toLowerCase().contains(query.toLowerCase()))
              .toList();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isMobile = screenWidth < 768;
    final isTablet = screenWidth >= 768 && screenWidth < 1200;
    final isDesktop = screenWidth >= 1200;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5DC),
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context, isMobile, isTablet, isDesktop),
      body: Container(
        width: double.infinity,
        height: screenHeight,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2C1810),
              Color(0xFF4A3B32),
              Color(0xFF5E4A40),
              Color(0xFF73594E),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: kToolbarHeight + (isMobile ? 20 : 40)),
                _buildWelcomeSection(isMobile, isTablet, isDesktop),
                _buildCategoriesSection(isMobile, isTablet, isDesktop),
                SizedBox(height: isMobile ? 10 : 20),
                Expanded(
                  child: Consumer<BagProvider>(
                    builder: (ctx, bagProvider, _) {
                      List<Bag> bagsToDisplay = _getBagsToDisplay(bagProvider);

                      if (isMobile) {
                        return _buildMobileLayout(bagsToDisplay, constraints);
                      } else {
                        return _buildWebLayout(
                            bagsToDisplay, isTablet, isDesktop, constraints);
                      }
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Bag> _getBagsToDisplay(BagProvider bagProvider) {
    if (_searchController.text.isNotEmpty) {
      return _filteredBags;
    } else if (selectedCategory == 'All') {
      return bagProvider.allBags;
    } else {
      return bagProvider.allBags
          .where((bag) => bag.brand == selectedCategory)
          .toList();
    }
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context, bool isMobile, bool isTablet, bool isDesktop) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: _isSearching
          ? _buildSearchField(isMobile, isTablet, isDesktop)
          : _buildLogoTitle(isMobile, isTablet, isDesktop),
      actions: _buildAppBarActions(isMobile, isTablet, isDesktop),
    );
  }

  Widget _buildLogoTitle(bool isMobile, bool isTablet, bool isDesktop) {
    double fontSize = isMobile ? 20 : (isTablet ? 22 : 24);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              Color(0xFFC0B283),
              Color(0xFFA89A73),
            ],
          ).createShader(bounds),
          child: Text(
            'Auréa',
            style: TextStyle(
              fontFamily: 'PlayfairDisplay',
              fontSize: fontSize,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFFC0B283),
                Color(0xFFA89A73),
              ],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            'Bags',
            style: TextStyle(
              fontFamily: 'PlayfairDisplay',
              fontSize: isMobile ? 10 : 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField(bool isMobile, bool isTablet, bool isDesktop) {
    double fontSize = isMobile ? 14 : (isTablet ? 15 : 16);
    return TextField(
      controller: _searchController,
      autofocus: true,
      decoration: InputDecoration(
        hintText: 'Search bags...',
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        border: InputBorder.none,
      ),
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontFamily: 'PlayfairDisplay',
      ),
    );
  }

  List<Widget> _buildAppBarActions(
      bool isMobile, bool isTablet, bool isDesktop) {
    double iconSize = isMobile ? 24 : (isTablet ? 25 : 26);
    return [
      IconButton(
        icon: Icon(_isSearching ? Icons.close : Icons.search,
            color: Colors.white, size: iconSize),
        onPressed: () {
          setState(() {
            _isSearching = !_isSearching;
            if (!_isSearching) {
              _searchController.clear();
            }
          });
        },
      ),
      Consumer<CartProvider>(
        builder: (ctx, cart, ch) => Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.shopping_bag_outlined,
                  color: Colors.white, size: iconSize),
              onPressed: () {
                _showCartDialog(context);
              },
            ),
            if (cart.itemCount > 0)
              Positioned(
                right: 6,
                top: 6,
                child: AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _pulseAnimation.value,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.red, Colors.redAccent, Colors.pink],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.5),
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        constraints:
                            const BoxConstraints(minWidth: 20, minHeight: 20),
                        child: Text(
                          '${cart.itemCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
      const SizedBox(width: 12),
    ];
  }

  Widget _buildWelcomeSection(bool isMobile, bool isTablet, bool isDesktop) {
    double titleFontSize = isMobile ? 32 : (isTablet ? 38 : 42);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedBuilder(
            animation: _shimmerController,
            builder: (context, child) {
              return ShaderMask(
                shaderCallback: (bounds) {
                  return LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.white.withOpacity(0.5),
                      const Color(0xFFE0D6C1),
                      const Color(0xFFA89A73),
                      Colors.white.withOpacity(0.5),
                    ],
                    stops: [
                      (_shimmerAnimation.value - 0.3).clamp(0.0, 1.0),
                      (_shimmerAnimation.value - 0.1).clamp(0.0, 1.0),
                      (_shimmerAnimation.value + 0.1).clamp(0.0, 1.0),
                      (_shimmerAnimation.value + 0.3).clamp(0.0, 1.0),
                    ],
                  ).createShader(bounds);
                },
                child: Text(
                  'Discover Luxury',
                  style: TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 2,
                    shadows: const [
                      Shadow(
                        color: Color.fromARGB(204, 0, 0, 0),
                        blurRadius: 8,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          SizedBox(height: isMobile ? 8 : 12),
          Text(
            'Premium Collections',
            style: TextStyle(
              fontFamily: 'PlayfairDisplay',
              fontSize: isMobile ? 20 : 24,
              color: const Color(0xFFE0D6C1),
              fontWeight: FontWeight.w500,
              letterSpacing: 1.5,
              shadows: const [
                Shadow(
                  color: Color.fromARGB(153, 0, 0, 0),
                  blurRadius: 4,
                  offset: Offset(1, 1),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection(bool isMobile, bool isTablet, bool isDesktop) {
    double chipFontSize = isMobile ? 13 : 15;
    return SizedBox(
      height: isMobile ? 50 : 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 24),
        itemCount: categories.length,
        itemBuilder: (ctx, index) {
          final category = categories[index];
          final isSelected = selectedCategory == category;
          final brandTheme = BrandTheme.getTheme(category);

          final chipBackgroundColor =
              isSelected ? brandTheme.primaryColor : Colors.white;
          final chipTextColor =
              isSelected ? Colors.white : const Color(0xFF8B5E3C);

          return Container(
            margin: EdgeInsets.only(right: isMobile ? 8 : 16),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              child: FilterChip(
                label: Text(
                  category,
                  style: TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    color: chipTextColor,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: chipFontSize,
                    letterSpacing: 0.5,
                  ),
                ),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    selectedCategory = category;
                    currentPageIndex = 0;
                  });
                  if (_pageController.hasClients && mounted) {
                    _pageController.animateToPage(
                      0,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                backgroundColor: chipBackgroundColor,
                selectedColor: chipBackgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: BorderSide(
                    color: isSelected
                        ? brandTheme.gradient.last.withOpacity(0.8)
                        : Colors.white.withOpacity(0.4),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                showCheckmark: isSelected,
                checkmarkColor: chipTextColor,
                shadowColor: isSelected
                    ? brandTheme.primaryColor.withOpacity(0.5)
                    : Colors.transparent,
                elevation: isSelected ? 8 : 2,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMobileLayout(
      List<Bag> filteredBags, BoxConstraints constraints) {
    double cardHeight = constraints.maxHeight * 0.7;
    if (filteredBags.isEmpty) {
      return const Center(
        child: Text(
          'No bags found.',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            color: Colors.white70,
            fontSize: 18,
          ),
        ),
      );
    }

    return SizedBox(
      height: cardHeight,
      child: PageView.builder(
        controller: _pageController,
        itemCount: filteredBags.length,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (index) {
          if (mounted) {
            setState(() {
              currentPageIndex = index;
            });
          }
        },
        itemBuilder: (ctx, index) {
          if (index < 0 || index >= filteredBags.length) {
            return const SizedBox.shrink();
          }

          final bag = filteredBags[index];
          final brandTheme = BrandTheme.getTheme(bag.brand);

          return AnimatedBuilder(
            animation: _pageController,
            builder: (context, child) {
              double value = 0.0;
              if (_pageController.position.haveDimensions) {
                value = index - (_pageController.page ?? 0);
              }

              final double scale = math.max(0.85, (1 - value.abs() * 0.15));
              final double opacity = math.max(0.5, (1 - value.abs() * 0.5));
              final double rotationY = value * -math.pi / 4;

              return Transform(
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001) // 3D perspective
                  ..rotateY(rotationY),
                alignment:
                    value > 0 ? Alignment.centerLeft : Alignment.centerRight,
                child: Transform.scale(
                  scale: scale,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 20),
                    child: Opacity(
                      opacity: opacity,
                      child: SwipeableCard(
                        key: ValueKey(bag.id),
                        bag: bag,
                        brandTheme: brandTheme,
                        isActive: index == currentPageIndex,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/details',
                            arguments: {'bagId': bag.id, 'brand': bag.brand},
                          );
                        },
                        onSwipeRight: () {
                          _addToCart(bag);
                        },
                        onSwipeUp: () {
                          _addToCart(bag);
                        },
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildWebLayout(List<Bag> filteredBags, bool isTablet, bool isDesktop,
      BoxConstraints constraints) {
    if (filteredBags.isEmpty) {
      return const Center(
        child: Text(
          'No bags found.',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            color: Colors.white70,
            fontSize: 18,
          ),
        ),
      );
    }

    int crossAxisCount = isDesktop
        ? 4
        : isTablet
            ? 3
            : 2;
    double childAspectRatio = isDesktop ? 0.75 : (isTablet ? 0.85 : 0.95);

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
      ),
      itemCount: filteredBags.length,
      itemBuilder: (ctx, index) {
        final bag = filteredBags[index];
        final brandTheme = BrandTheme.getTheme(bag.brand);

        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              '/details',
              arguments: {'bagId': bag.id, 'brand': bag.brand},
            );
          },
          child: EnhancedWebBagCard(
            bag: bag,
            brandTheme: brandTheme,
            onAddToCart: () => _addToCart(bag),
          ),
        );
      },
    );
  }

  void _addToCart(Bag bag) {
    Provider.of<CartProvider>(context, listen: false).addItem(
      bag.id,
      bag.name,
      bag.price,
      bag.imageUrl,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Color(0xFF2C1810)),
              SizedBox(width: 12),
              Text(
                'Item added to cart!',
                style: TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2C1810)),
              ),
            ],
          ),
          backgroundColor: const Color(0xFFC0B283),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(16),
        ),
      );
    }
  }

  void _showCartDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF3E2723),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        title: const Text(
          'Shopping Cart',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            color: Color(0xFFE0D6C1),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        content: Consumer<CartProvider>(
          builder: (ctx, cart, ch) => SizedBox(
            width: double.maxFinite,
            height: 350,
            child: cart.itemCount == 0
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_bag_outlined,
                          size: 60,
                          color: Colors.white30,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Your cart is empty',
                          style: TextStyle(
                            fontFamily: 'PlayfairDisplay',
                            color: Colors.white70,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (ctx, index) {
                      final item = cart.items.values.toList()[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white.withOpacity(0.1),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                item.imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(
                                    Icons.image_not_supported,
                                    color: Colors.white.withOpacity(0.5),
                                  );
                                },
                              ),
                            ),
                          ),
                          title: Text(
                            item.name,
                            style: const TextStyle(
                              fontFamily: 'PlayfairDisplay',
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            '\$${item.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontFamily: 'PlayfairDisplay',
                              color: Color(0xFFA89A73),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline,
                                    color: Colors.white70),
                                onPressed: () {
                                  Provider.of<CartProvider>(context,
                                          listen: false)
                                      .removeSingleItem(item.bagId);
                                },
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color:
                                      const Color(0xFFA89A73).withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '${item.quantity}x',
                                  style: const TextStyle(
                                    fontFamily: 'PlayfairDisplay',
                                    color: Color(0xFFA89A73),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text(
              'Close',
              style: TextStyle(
                fontFamily: 'PlayfairDisplay',
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
          ),
          Consumer<CartProvider>(
            builder: (ctx, cart, ch) => ElevatedButton(
              onPressed: cart.itemCount == 0
                  ? null
                  : () {
                      cart.clear();
                      Navigator.of(ctx).pop();
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFA89A73),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Clear Cart',
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SwipeableCard extends StatefulWidget {
  final Bag bag;
  final BrandTheme brandTheme;
  final bool isActive;
  final VoidCallback onTap;
  final VoidCallback onSwipeRight;
  final VoidCallback onSwipeUp;

  const SwipeableCard({
    Key? key,
    required this.bag,
    required this.brandTheme,
    required this.isActive,
    required this.onTap,
    required this.onSwipeRight,
    required this.onSwipeUp,
  }) : super(key: key);

  @override
  State<SwipeableCard> createState() => _SwipeableCardState();
}

class _SwipeableCardState extends State<SwipeableCard>
    with TickerProviderStateMixin {
  Offset _dragOffset = Offset.zero;
  bool _isSwipedOut = false;
  bool _isSwipedUp = false;
  static const double _swipeThreshold = 100.0;

  late AnimationController _swipeUpController;
  late Animation<double> _swipeUpAnimation;
  late AnimationController _tickController;
  late Animation<double> _tickAnimation;

  @override
  void initState() {
    super.initState();

    _swipeUpController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _swipeUpAnimation = Tween<double>(
      begin: 0.0,
      end: -150.0,
    ).animate(CurvedAnimation(
      parent: _swipeUpController,
      curve: Curves.easeInBack,
    ));

    _tickController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _tickAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _tickController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void dispose() {
    _swipeUpController.dispose();
    _tickController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        double imageSize = constraints.maxWidth * 0.75;
        double fontSizeTitle = constraints.maxWidth * 0.1;
        double fontSizeBrand = constraints.maxWidth * 0.05;
        double fontSizePrice = constraints.maxWidth * 0.07;

        return GestureDetector(
          onTap: widget.onTap,
          onPanStart: (details) {
            if (_isSwipedOut || _isSwipedUp) return;
          },
          onPanUpdate: (details) {
            if (_isSwipedOut || _isSwipedUp) return;
            setState(() {
              _dragOffset += details.delta;
            });
          },
          onPanEnd: (details) {
            if (_isSwipedOut || _isSwipedUp) return;

            if (_dragOffset.dx > _swipeThreshold) {
              // Swipe right
              setState(() {
                _isSwipedOut = true;
              });
              widget.onSwipeRight();
              HapticFeedback.mediumImpact();
            } else if (_dragOffset.dy < -_swipeThreshold) {
              // Swipe up - new functionality
              setState(() {
                _isSwipedUp = true;
              });
              _swipeUpController.forward();
              _tickController.forward();
              widget.onSwipeUp();
              HapticFeedback.heavyImpact();

              // Reset after animation
              Future.delayed(const Duration(milliseconds: 1500), () {
                if (mounted) {
                  _swipeUpController.reset();
                  _tickController.reset();
                  setState(() {
                    _isSwipedUp = false;
                    _dragOffset = Offset.zero;
                  });
                }
              });
            } else {
              setState(() {
                _dragOffset = Offset.zero;
              });
            }
          },
          child: AnimatedBuilder(
            animation: Listenable.merge([_swipeUpController, _tickController]),
            builder: (context, child) {
              return Stack(
                children: [
                  // Main card with swipe animations
                  TweenAnimationBuilder<Offset>(
                    tween: Tween<Offset>(
                      begin: _dragOffset,
                      end: _isSwipedOut
                          ? Offset(constraints.maxWidth, 0)
                          : _isSwipedUp
                              ? Offset(0, _swipeUpAnimation.value)
                              : Offset.zero,
                    ),
                    duration: const Duration(milliseconds: 400),
                    curve: _isSwipedOut ? Curves.easeInBack : Curves.elasticOut,
                    onEnd: () {
                      if (_isSwipedOut) {
                        Future.delayed(const Duration(milliseconds: 100), () {
                          if (mounted) {
                            setState(() {
                              _isSwipedOut = false;
                              _dragOffset = Offset.zero;
                            });
                          }
                        });
                      }
                    },
                    builder: (context, offset, child) {
                      final double cardAngle = !_isSwipedUp
                          ? (offset.dx / (constraints.maxWidth * 2))
                              .clamp(-0.1, 0.1)
                          : 0.0;

                      return Transform.translate(
                        offset: offset,
                        child: Transform.rotate(
                          angle: cardAngle,
                          child: child,
                        ),
                      );
                    },
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: _isSwipedUp ? 0.3 : 1.0,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: widget.brandTheme.gradient,
                            stops: const [0.0, 0.3, 0.7, 1.0],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: widget.brandTheme.primaryColor
                                  .withOpacity(widget.isActive ? 0.5 : 0.3),
                              blurRadius: widget.isActive ? 25 : 15,
                              offset: Offset(0, widget.isActive ? 12 : 8),
                              spreadRadius: widget.isActive ? 3 : 1,
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Swipe right indicator
                            Positioned.fill(
                              child: AnimatedOpacity(
                                duration: const Duration(milliseconds: 200),
                                opacity:
                                    (_dragOffset.dx.abs() / _swipeThreshold)
                                        .clamp(0.0, 1.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(32),
                                    color: widget.brandTheme.primaryColor
                                        .withOpacity(0.7),
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 30),
                                      child: Transform.scale(
                                        scale: 0.8 +
                                            ((_dragOffset.dx.abs() /
                                                        _swipeThreshold)
                                                    .clamp(0.0, 1.0) *
                                                0.4),
                                        child: const Icon(
                                          Icons.add_shopping_cart,
                                          color: Colors.white,
                                          size: 40,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Swipe up indicator
                            Positioned.fill(
                              child: AnimatedOpacity(
                                duration: const Duration(milliseconds: 200),
                                opacity: (_dragOffset.dy < 0
                                        ? (-_dragOffset.dy / _swipeThreshold)
                                        : 0.0)
                                    .clamp(0.0, 1.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(32),
                                    color: widget.brandTheme.primaryColor
                                        .withOpacity(0.7),
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Transform.scale(
                                          scale: 0.8 +
                                              ((_dragOffset.dy < 0
                                                          ? (-_dragOffset.dy /
                                                              _swipeThreshold)
                                                          : 0.0)
                                                      .clamp(0.0, 1.0) *
                                                  0.4),
                                          child: Container(
                                            width: 60,
                                            height: 60,
                                            decoration: BoxDecoration(
                                              color:
                                                  Colors.white.withOpacity(0.9),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.shopping_cart,
                                              color: widget
                                                  .brandTheme.primaryColor,
                                              size: 30,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.white.withOpacity(0.9),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.arrow_upward,
                                                color: widget
                                                    .brandTheme.primaryColor,
                                                size: 16,
                                              ),
                                              const SizedBox(width: 4),
                                              Icon(
                                                Icons.arrow_upward,
                                                color: widget
                                                    .brandTheme.primaryColor,
                                                size: 16,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Card content
                            Column(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Center(
                                    child: Hero(
                                      tag: 'bag-${widget.bag.id}',
                                      child: AnimatedContainer(
                                        duration:
                                            const Duration(milliseconds: 300),
                                        width: widget.isActive
                                            ? imageSize
                                            : imageSize * 0.9,
                                        height: widget.isActive
                                            ? imageSize
                                            : imageSize * 0.9,
                                        child: FittedBox(
                                          fit: BoxFit.contain,
                                          child: Image.asset(
                                            widget.bag.imageUrl,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return Icon(
                                                Icons.shopping_bag,
                                                size: 80,
                                                color: Colors.white
                                                    .withOpacity(0.5),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.95),
                                      borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(32),
                                        bottomRight: Radius.circular(32),
                                      ),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 28, vertical: 20),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          widget.bag.brand,
                                          style: TextStyle(
                                            fontFamily: 'PlayfairDisplay',
                                            color:
                                                widget.brandTheme.primaryColor,
                                            fontSize: fontSizeBrand,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 1.5,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          widget.bag.name,
                                          style: TextStyle(
                                            fontFamily: 'PlayfairDisplay',
                                            color: Colors.black87,
                                            fontSize: fontSizeTitle,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          "\$${widget.bag.price.toStringAsFixed(0)}",
                                          style: TextStyle(
                                            fontFamily: 'PlayfairDisplay',
                                            color:
                                                widget.brandTheme.primaryColor,
                                            fontSize: fontSizePrice,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Success tick animation overlay
                  if (_isSwipedUp)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          color:
                              widget.brandTheme.primaryColor.withOpacity(0.9),
                        ),
                        child: Center(
                          child: AnimatedBuilder(
                            animation: _tickAnimation,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _tickAnimation.value,
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: widget.brandTheme.primaryColor
                                            .withOpacity(0.5),
                                        blurRadius: 20,
                                        spreadRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: widget.brandTheme.primaryColor,
                                    size: 60,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

class EnhancedWebBagCard extends StatefulWidget {
  final Bag bag;
  final BrandTheme brandTheme;
  final VoidCallback onAddToCart;

  const EnhancedWebBagCard({
    Key? key,
    required this.bag,
    required this.brandTheme,
    required this.onAddToCart,
  }) : super(key: key);

  @override
  State<EnhancedWebBagCard> createState() => _EnhancedWebBagCardState();
}

class _EnhancedWebBagCardState extends State<EnhancedWebBagCard>
    with SingleTickerProviderStateMixin {
  bool isHovered = false;
  late AnimationController _buttonController;
  late Animation<double> _buttonAnimation;

  @override
  void initState() {
    super.initState();
    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _buttonAnimation = CurvedAnimation(
      parent: _buttonController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _buttonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        double imageSize = constraints.maxWidth * 0.75;
        double fontSizeTitle = constraints.maxWidth * 0.07;
        double fontSizeBrand = constraints.maxWidth * 0.04;
        double fontSizePrice = constraints.maxWidth * 0.06;
        return MouseRegion(
          onEnter: (_) {
            if (mounted) {
              setState(() => isHovered = true);
              _buttonController.forward();
            }
          },
          onExit: (_) {
            if (mounted) {
              setState(() => isHovered = false);
              _buttonController.reverse();
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            transform: Matrix4.identity()..scale(isHovered ? 1.05 : 1.0),
            child: Card(
              elevation: isHovered ? 25 : 15,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: widget.brandTheme.gradient,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.brandTheme.primaryColor.withOpacity(0.5),
                      blurRadius: isHovered ? 25 : 15,
                      offset: Offset(0, isHovered ? 12 : 8),
                      spreadRadius: isHovered ? 3 : 1,
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Center(
                            child: Hero(
                              tag: 'bag-${widget.bag.id}',
                              child: SizedBox(
                                width: imageSize,
                                height: imageSize,
                                child: FittedBox(
                                  fit: BoxFit.contain,
                                  child: Image.asset(
                                    widget.bag.imageUrl,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.shopping_bag,
                                        size: 100,
                                        color: Colors.white.withOpacity(0.5),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.95),
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(28),
                                bottomRight: Radius.circular(28),
                              ),
                            ),
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  widget.bag.brand,
                                  style: TextStyle(
                                    fontFamily: 'PlayfairDisplay',
                                    color: widget.brandTheme.primaryColor,
                                    fontSize: fontSizeBrand,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  widget.bag.name,
                                  style: TextStyle(
                                    fontFamily: 'PlayfairDisplay',
                                    color: Colors.black87,
                                    fontSize: fontSizeTitle,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  "\$${widget.bag.price.toStringAsFixed(0)}",
                                  style: TextStyle(
                                    fontFamily: 'PlayfairDisplay',
                                    color: widget.brandTheme.primaryColor,
                                    fontSize: fontSizePrice,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    AnimatedBuilder(
                      animation: _buttonAnimation,
                      builder: (context, child) {
                        return Positioned(
                          bottom: 20,
                          right: 20,
                          child: Transform.scale(
                            scale: _buttonAnimation.value,
                            child: Opacity(
                              opacity: _buttonAnimation.value,
                              child: ElevatedButton.icon(
                                onPressed: widget.onAddToCart,
                                icon: const Icon(Icons.add_shopping_cart,
                                    color: Colors.white, size: 20),
                                label: const Text(
                                  'Add',
                                  style: TextStyle(
                                    fontFamily: 'PlayfairDisplay',
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      widget.brandTheme.primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 10),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
