import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';

/// Splash Screen for FlexBank mobile banking application
/// Provides branded app launch experience while initializing banking services
/// and determining user authentication status
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  bool _isInitializing = true;
  String _initializationStatus = 'Initializing...';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  /// Setup animations for logo and loading indicator
  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _animationController.forward();
  }

  /// Initialize app services and determine navigation route
  Future<void> _initializeApp() async {
    try {
      // Simulate checking biometric authentication availability
      await Future.delayed(const Duration(milliseconds: 800));
      if (mounted) {
        setState(() {
          _initializationStatus = 'Checking authentication...';
        });
      }

      // Simulate loading encrypted user preferences
      await Future.delayed(const Duration(milliseconds: 600));
      if (mounted) {
        setState(() {
          _initializationStatus = 'Loading preferences...';
        });
      }

      // Simulate fetching banking configurations
      await Future.delayed(const Duration(milliseconds: 600));
      if (mounted) {
        setState(() {
          _initializationStatus = 'Preparing data...';
        });
      }

      // Simulate preparing cached transaction data
      await Future.delayed(const Duration(milliseconds: 500));

      // Check authentication status and navigate
      await _navigateToNextScreen();
    } catch (e) {
      // Handle initialization errors
      if (mounted) {
        setState(() {
          _isInitializing = false;
          _initializationStatus = 'Initialization failed';
        });
        _showRetryOption();
      }
    }
  }

  /// Determine next screen based on authentication status
  Future<void> _navigateToNextScreen() async {
    if (!mounted) return;

    // Simulate checking user authentication status
    // In production, this would check secure storage for valid session
    final bool isAuthenticated = false; // Mock: No authenticated session
    final bool isNewUser = true; // Mock: New user

    // Wait for animation to complete
    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    // Navigate based on authentication status
    if (isAuthenticated) {
      // Authenticated users go directly to Home dashboard
      Navigator.pushReplacementNamed(context, '/home-screen');
    } else if (isNewUser) {
      // New users see registration flow
      Navigator.pushReplacementNamed(context, '/sign-up-screen');
    } else {
      // Returning users reach Sign In screen
      Navigator.pushReplacementNamed(context, '/sign-in-screen');
    }
  }

  /// Show retry option when initialization fails
  void _showRetryOption() {
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted && !_isInitializing) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: Text(
              'Connection Error',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            content: Text(
              'Unable to initialize the app. Please check your internet connection and try again.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  setState(() {
                    _isInitializing = true;
                    _initializationStatus = 'Retrying...';
                  });
                  _initializeApp();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primary,
              theme.colorScheme.primaryContainer,
              theme.colorScheme.secondary,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              _buildLogo(theme),
              SizedBox(height: 4.h),
              _buildAppName(theme),
              SizedBox(height: 2.h),
              _buildTagline(theme),
              const Spacer(flex: 2),
              _buildLoadingIndicator(theme),
              SizedBox(height: 2.h),
              _buildInitializationStatus(theme),
              SizedBox(height: 6.h),
            ],
          ),
        ),
      ),
    );
  }

  /// Build animated logo
  Widget _buildLogo(ThemeData theme) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: Container(
              width: 30.w,
              height: 30.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: 'account_balance',
                  size: 15.w,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Build app name
  Widget _buildAppName(ThemeData theme) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Text(
            'FlexBank',
            style: theme.textTheme.headlineLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        );
      },
    );
  }

  /// Build tagline
  Widget _buildTagline(ThemeData theme) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Text(
            'Banking Made Simple',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              letterSpacing: 0.5,
            ),
          ),
        );
      },
    );
  }

  /// Build loading indicator
  Widget _buildLoadingIndicator(ThemeData theme) {
    return _isInitializing
        ? SizedBox(
            width: 8.w,
            height: 8.w,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(
                Colors.white.withValues(alpha: 0.9),
              ),
            ),
          )
        : CustomIconWidget(
            iconName: 'error_outline',
            size: 8.w,
            color: Colors.white.withValues(alpha: 0.9),
          );
  }

  /// Build initialization status text
  Widget _buildInitializationStatus(ThemeData theme) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: Text(
        _initializationStatus,
        key: ValueKey<String>(_initializationStatus),
        style: theme.textTheme.bodyMedium?.copyWith(
          color: Colors.white.withValues(alpha: 0.8),
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
