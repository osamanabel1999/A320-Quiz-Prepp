// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class A320SubjectsMenu extends StatefulWidget {
  final double? width;
  final double? height;

  // الأكشنز الخاصة بكل قسم
  final Future Function()? onA320ExamTap;
  final Future Function()? onApuTap;
  final Future Function()? onAutoFlightTap;
  final Future Function()? onCommunicationsTap;
  final Future Function()? onDoorsTap;
  final Future Function()? onElectricalTap;
  final Future Function()? onEnginesTap;
  final Future Function()? onEquipmentTap;
  final Future Function()? onFireProtectionTap;
  final Future Function()? onFlightControlsTap;
  final Future Function()? onFmgsNavigationTap;
  final Future Function()? onFuelTap;
  final Future Function()? onHydraulicsTap;
  final Future Function()? onIceAndRainTap;
  final Future Function()? onOxygenTap;
  final Future Function()? onPneumaticsTap;
  final Future Function()? onIndicatingAndRecordingTap;

  // Paywall legal & support actions (3 parameters only)
  final Future Function()? onPrivacyPolicyTap;
  final Future Function()? onTermsOfUseTap;
  final Future Function()? onContactUsTap;

  const A320SubjectsMenu({
    Key? key,
    this.width,
    this.height,
    this.onA320ExamTap,
    this.onApuTap,
    this.onAutoFlightTap,
    this.onCommunicationsTap,
    this.onDoorsTap,
    this.onElectricalTap,
    this.onEnginesTap,
    this.onEquipmentTap,
    this.onFireProtectionTap,
    this.onFlightControlsTap,
    this.onFmgsNavigationTap,
    this.onFuelTap,
    this.onHydraulicsTap,
    this.onIceAndRainTap,
    this.onOxygenTap,
    this.onPneumaticsTap,
    this.onIndicatingAndRecordingTap,
    this.onPrivacyPolicyTap,
    this.onTermsOfUseTap,
    this.onContactUsTap,
  }) : super(key: key);

  @override
  State<A320SubjectsMenu> createState() => _A320SubjectsMenuState();
}

class _A320SubjectsMenuState extends State<A320SubjectsMenu>
    with TickerProviderStateMixin {
  // ===========================================================================
  // REVENUECAT CONFIGURATION (A320 QUIZ PREP)
  // ===========================================================================
  static const String _kAppleApiKey = 'appl_YKYxmmiBLPDrueSjiSZByyrbHkS';
  static const String _kProEntitlementId = 'a320_quiz_pro';
  static const String _kDefaultLifetimePackageId = '\u0024rc_lifetime';
  static const String _kDirectProductId = 'com.a320quizprep.lifetime';

  // نفس لوحة ألوان الكوكبت الاحترافية للتطبيق بالكامل
  static const Color _bgTop = Color(0xFF050A14);
  static const Color _bgMid = Color(0xFF0A1426);
  static const Color _bgBottom = Color(0xFF050912);
  static const Color _accentCyan = Color(0xFF38BDF8);
  static const Color _accentBlue = Color(0xFF2563EB);
  static const Color _cardSurface = Color(0xFF0C172B);
  static const Color _cardElevated = Color(0xFF122340);
  static const Color _successEmerald = Color(0xFF10B981);
  static const Color _dangerCrimson = Color(0xFFEF4444);

  // Persist confirmed purchase across widget rebuilds in session
  static bool _sessionProConfirmed = false;

  late final AnimationController _entranceController;
  late final AnimationController _pulseController;

  // Navigation & Pending Action
  bool _showPaywall = false;
  Future Function()? _pendingAction;

  // RevenueCat State (Handled 100% internally)
  bool _isPro = _sessionProConfirmed;
  bool _listenerAttached = false;
  bool _isLoadingOfferings = false;
  bool _isPurchasing = false;
  bool _isRestoring = false;
  Package? _lifetimePackage;
  StoreProduct? _directProduct;
  String? _livePriceString;
  String? _lastLoadError;

  // Toast State
  String? _toastMessage;
  Color _toastAccent = _accentCyan;
  IconData _toastIcon = Icons.info_outline_rounded;
  Timer? _toastTimer;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    )..forward();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);

    _initRevenueCatCheck();
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    if (_listenerAttached && !kIsWeb) {
      try {
        Purchases.removeCustomerInfoUpdateListener(_onCustomerInfoUpdated);
      } catch (_) {}
      _listenerAttached = false;
    }
    _entranceController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _handleBack() async {
    if (_showPaywall) {
      setState(() => _showPaywall = false);
      return;
    }
    await Navigator.of(context).maybePop();
  }

  // ===========================================================================
  // REVENUECAT SYNC & BULLETPROOF UNLOCK
  // ===========================================================================
  bool _hasProAccess(CustomerInfo info) {
    if (info.entitlements.active.containsKey(_kProEntitlementId)) {
      return true;
    }
    if (info.entitlements.active.isNotEmpty) {
      return true;
    }
    final String? loadedProductId =
        _lifetimePackage?.storeProduct.identifier ?? _directProduct?.identifier;
    if (info.allPurchasedProductIdentifiers.contains(_kDirectProductId) ||
        (loadedProductId != null &&
            info.allPurchasedProductIdentifiers.contains(loadedProductId))) {
      return true;
    }
    for (final StoreTransaction tx in info.nonSubscriptionTransactions) {
      if (tx.productIdentifier == _kDirectProductId ||
          (loadedProductId != null &&
              tx.productIdentifier == loadedProductId)) {
        return true;
      }
    }
    return false;
  }

  CustomerInfo? _extractCustomerInfo(dynamic result) {
    if (result is CustomerInfo) {
      return result;
    }
    try {
      final dynamic info = result.customerInfo;
      if (info is CustomerInfo) {
        return info;
      }
    } catch (_) {}
    return null;
  }

  void _onCustomerInfoUpdated(CustomerInfo info) {
    final bool hasPro = _hasProAccess(info);
    if (hasPro) {
      _sessionProConfirmed = true;
    }
    if (!mounted) return;
    if (hasPro || !_sessionProConfirmed) {
      if (_isPro != hasPro) {
        setState(() => _isPro = hasPro);
      }
    }
  }

  Future<void> _unlockProAccess({required String message}) async {
    _sessionProConfirmed = true;
    if (!mounted) return;
    HapticFeedback.heavyImpact();
    final Future Function()? nextAction = _showPaywall ? _pendingAction : null;
    setState(() {
      _isPro = true;
      _showPaywall = false;
      _pendingAction = null;
    });
    _showToast(message, isSuccess: true);
    if (nextAction != null) {
      await nextAction();
    }
  }

  Future<bool> _ensureConfigured() async {
    if (kIsWeb) return false;
    try {
      final bool configured = await Purchases.isConfigured;
      if (!configured) {
        await Purchases.configure(PurchasesConfiguration(_kAppleApiKey));
      }
      if (!_listenerAttached) {
        Purchases.addCustomerInfoUpdateListener(_onCustomerInfoUpdated);
        _listenerAttached = true;
      }
      return true;
    } catch (e) {
      _lastLoadError = 'Config error: $e';
      return false;
    }
  }

  Future<void> _initRevenueCatCheck() async {
    if (kIsWeb) return;
    if (!await _ensureConfigured()) return;
    await Future.wait([
      _refreshEntitlementStatus(forceFresh: true),
      _loadLifetimeOffering(),
    ]);
  }

  Future<bool> _refreshEntitlementStatus({bool forceFresh = false}) async {
    if (!await _ensureConfigured()) return _isPro;
    try {
      if (forceFresh) {
        try {
          await Purchases.invalidateCustomerInfoCache();
        } catch (_) {}
      }
      final CustomerInfo info = await Purchases.getCustomerInfo();
      final bool hasPro = _hasProAccess(info);
      if (hasPro) {
        _sessionProConfirmed = true;
      }
      if (mounted && (hasPro || !_sessionProConfirmed)) {
        setState(() => _isPro = hasPro);
      }
      return hasPro || _sessionProConfirmed;
    } catch (_) {
      return _isPro;
    }
  }

  Future<void> _loadLifetimeOffering() async {
    if (!await _ensureConfigured()) return;
    if (mounted) {
      setState(() {
        _isLoadingOfferings = true;
        _lastLoadError = null;
      });
    }
    try {
      final Offerings offerings = await Purchases.getOfferings();
      final Offering? targetOffering = offerings.current ??
          offerings.getOffering('default') ??
          (offerings.all.values.isNotEmpty ? offerings.all.values.first : null);

      if (targetOffering != null) {
        final Package? pkg = targetOffering.lifetime ??
            targetOffering.getPackage(_kDefaultLifetimePackageId) ??
            (targetOffering.availablePackages.isNotEmpty
                ? targetOffering.availablePackages.first
                : null);

        if (pkg != null && mounted) {
          setState(() {
            _lifetimePackage = pkg;
            _livePriceString = pkg.storeProduct.priceString;
            _lastLoadError = null;
          });
          return;
        }
      }

      final List<StoreProduct> directProducts = await Purchases.getProducts(
        [_kDirectProductId],
        productCategory: ProductCategory.nonSubscription,
      );

      if (directProducts.isNotEmpty && mounted) {
        setState(() {
          _directProduct = directProducts.first;
          _livePriceString = directProducts.first.priceString;
          _lastLoadError = null;
        });
        return;
      }

      _lastLoadError = 'Apple returned 0 products for $_kDirectProductId';
    } on PlatformException catch (e) {
      final String detail = e.message ?? e.details?.toString() ?? 'Load error';
      _lastLoadError = 'RC [${e.code}]: $detail';
    } catch (e) {
      _lastLoadError = 'Load error: $e';
    } finally {
      if (mounted) {
        setState(() => _isLoadingOfferings = false);
      }
    }
  }

  Future<void> _handlePurchaseLifetime() async {
    if (_isPurchasing || _isRestoring) return;
    if (kIsWeb) {
      _showToast('Purchases are available on iOS devices.');
      return;
    }

    HapticFeedback.mediumImpact();
    setState(() => _isPurchasing = true);

    try {
      if (_lifetimePackage == null && _directProduct == null) {
        await _loadLifetimeOffering();
      }
      final Package? pkg = _lifetimePackage;
      final StoreProduct? direct = _directProduct;

      if (pkg == null && direct == null) {
        if (mounted) {
          _showToast(
            _lastLoadError ??
                'Unable to load product right now. Please try again.',
            isError: true,
          );
        }
        return;
      }

      final dynamic purchaseResult = (pkg != null)
          ? await Purchases.purchasePackage(pkg)
          : await Purchases.purchaseStoreProduct(direct!);

      final CustomerInfo? directInfo = _extractCustomerInfo(purchaseResult);
      bool hasPro = directInfo != null && _hasProAccess(directInfo);
      if (!hasPro) {
        hasPro = await _refreshEntitlementStatus(forceFresh: true);
      }

      await _unlockProAccess(
        message: 'Lifetime Pro unlocked. Welcome aboard.',
      );
    } on PlatformException catch (e) {
      final PurchasesErrorCode code = PurchasesErrorHelper.getErrorCode(e);
      if (code == PurchasesErrorCode.productAlreadyPurchasedError) {
        try {
          await Purchases.invalidateCustomerInfoCache();
        } catch (_) {}
        try {
          final CustomerInfo restoredInfo = await Purchases.restorePurchases();
          if (_hasProAccess(restoredInfo)) {
            await _unlockProAccess(
              message: 'Purchase restored. Full access unlocked.',
            );
            return;
          }
        } catch (_) {}
      }
      if (code != PurchasesErrorCode.purchaseCancelledError && mounted) {
        final String errMsg = e.message ?? 'Please try again.';
        _showToast('Purchase error [${e.code}]: $errMsg', isError: true);
      }
    } catch (e) {
      if (mounted) {
        _showToast('Error: $e', isError: true);
      }
    } finally {
      if (mounted) {
        setState(() => _isPurchasing = false);
      }
    }
  }

  Future<void> _handleRestorePurchases() async {
    if (_isRestoring || _isPurchasing) return;
    if (kIsWeb) {
      _showToast('Restore is available on iOS devices.');
      return;
    }

    HapticFeedback.lightImpact();
    setState(() => _isRestoring = true);

    try {
      if (!await _ensureConfigured()) return;
      try {
        await Purchases.invalidateCustomerInfoCache();
      } catch (_) {}

      final CustomerInfo info = await Purchases.restorePurchases();
      final bool hasPro = _hasProAccess(info);
      if (!mounted) return;

      if (hasPro) {
        await _unlockProAccess(
          message: 'Purchase restored. Full access unlocked.',
        );
      } else {
        _showToast('No previous purchase found for this account.');
      }
    } catch (_) {
      if (mounted) {
        _showToast(
          'Restore failed. Check your connection and try again.',
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isRestoring = false);
      }
    }
  }

  void _showToast(
    String message, {
    bool isSuccess = false,
    bool isError = false,
  }) {
    _toastTimer?.cancel();
    if (!mounted) return;
    setState(() {
      _toastMessage = message;
      _toastAccent = isSuccess
          ? _successEmerald
          : isError
              ? _dangerCrimson
              : _accentCyan;
      _toastIcon = isSuccess
          ? Icons.check_circle_outline_rounded
          : isError
              ? Icons.error_outline_rounded
              : Icons.info_outline_rounded;
    });
    _toastTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _toastMessage = null);
      }
    });
  }

  // ===========================================================================
  // ACCESS GATING (ALL SUBJECTS & FULL EXAM REQUIRE PRO)
  // ===========================================================================
  void _openPaywall({Future Function()? pendingAction}) {
    if (pendingAction != null) {
      _pendingAction = pendingAction;
    }
    if (_livePriceString == null && !_isLoadingOfferings && !kIsWeb) {
      _loadLifetimeOffering();
    }
    setState(() => _showPaywall = true);
  }

  Future<void> _handleProtectedSubjectTap({
    required String title,
    required String description,
    required Future Function()? action,
  }) async {
    if (_isPro || _sessionProConfirmed) {
      if (action != null) {
        await action();
      }
      return;
    }

    if (_livePriceString == null && !_isLoadingOfferings && !kIsWeb) {
      _loadLifetimeOffering();
    }

    HapticFeedback.lightImpact();
    _pendingAction = action;
    await _showUnlockPromptDialog(
      title: title,
      description: description,
      action: action,
    );
  }

  Future<void> _showUnlockPromptDialog({
    required String title,
    required String description,
    required Future Function()? action,
  }) async {
    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Unlock Pro',
      barrierColor: const Color(0xCC030711),
      transitionDuration: const Duration(milliseconds: 210),
      pageBuilder: (dialogContext, anim1, anim2) {
        return BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(24, 26, 24, 18),
                    decoration: BoxDecoration(
                      color: _cardSurface,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: _accentCyan.withOpacity(0.32),
                        width: 1.4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: _accentBlue.withOpacity(0.22),
                          blurRadius: 28,
                          spreadRadius: 1,
                        ),
                        const BoxShadow(
                          color: Color(0xA6000000),
                          blurRadius: 32,
                          offset: Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              color: _bgMid,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: _accentCyan.withOpacity(0.45),
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _accentCyan.withOpacity(0.18),
                                  blurRadius: 14,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.lock_outline_rounded,
                              color: _accentCyan,
                              size: 25,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 19.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          description,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.70),
                            fontSize: 13.5,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 22),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(dialogContext).pop();
                            _openPaywall(pendingAction: action);
                          },
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(13),
                              gradient: const LinearGradient(
                                colors: [_accentCyan, _accentBlue],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _accentBlue.withOpacity(0.35),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                'Unlock Now',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white.withOpacity(0.62),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                          child: const Text(
                            'Not Now',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (ctx, anim, secondaryAnim, child) {
        final CurvedAnimation curved = CurvedAnimation(
          parent: anim,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.94, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  // ===========================================================================
  // ROOT BUILD
  // ===========================================================================
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_bgTop, _bgMid, _bgBottom],
          stops: [0.0, 0.52, 1.0],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              child: _showPaywall
                  ? KeyedSubtree(
                      key: const ValueKey('a320_quiz_paywall'),
                      child: _buildPaywallScreen(),
                    )
                  : KeyedSubtree(
                      key: const ValueKey('a320_subjects_menu'),
                      child: _buildSubjectsMenuView(),
                    ),
            ),
          ),
          if (_toastMessage != null)
            Positioned(
              left: 20,
              right: 20,
              top: MediaQuery.of(context).padding.top + 12,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Material(
                    color: Colors.transparent,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: _cardSurface.withOpacity(0.96),
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(
                          color: _toastAccent.withOpacity(0.5),
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x66000000),
                            blurRadius: 18,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(_toastIcon, color: _toastAccent, size: 18),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              _toastMessage!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ===========================================================================
  // ORIGINAL SUBJECTS MENU VIEW (EXACT DESIGN & CARDS PRESERVED)
  // ===========================================================================
  Widget _buildSubjectsMenuView() {
    final List<_SubjectItemData> subjects = [
      _SubjectItemData(
        title: 'APU',
        ataCode: 'ATA 49',
        icon: Icons.settings_power_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 APU (ATA 49) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onApuTap,
      ),
      _SubjectItemData(
        title: 'Auto Flight',
        ataCode: 'ATA 22',
        icon: Icons.flight_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Auto Flight (ATA 22) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onAutoFlightTap,
      ),
      _SubjectItemData(
        title: 'Communications',
        ataCode: 'ATA 23',
        icon: Icons.headset_mic_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Communications (ATA 23) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onCommunicationsTap,
      ),
      _SubjectItemData(
        title: 'Doors',
        ataCode: 'ATA 52',
        icon: Icons.door_sliding_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Doors (ATA 52) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onDoorsTap,
      ),
      _SubjectItemData(
        title: 'Electrical',
        ataCode: 'ATA 24',
        icon: Icons.electrical_services_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Electrical (ATA 24) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onElectricalTap,
      ),
      _SubjectItemData(
        title: 'Engines',
        ataCode: 'ATA 70',
        icon: Icons.settings_suggest_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Engines (ATA 70) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onEnginesTap,
      ),
      _SubjectItemData(
        title: 'Equipment',
        ataCode: 'ATA 25',
        icon: Icons.airline_seat_recline_normal_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Equipment (ATA 25) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onEquipmentTap,
      ),
      _SubjectItemData(
        title: 'Fire Protection',
        ataCode: 'ATA 26',
        icon: Icons.local_fire_department_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Fire Protection (ATA 26) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onFireProtectionTap,
      ),
      _SubjectItemData(
        title: 'Flight Controls',
        ataCode: 'ATA 27',
        icon: Icons.tune_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Flight Controls (ATA 27) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onFlightControlsTap,
      ),
      _SubjectItemData(
        title: 'FMGS & Navigation',
        ataCode: 'ATA 34',
        icon: Icons.explore_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 FMGS & Navigation (ATA 34) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onFmgsNavigationTap,
      ),
      _SubjectItemData(
        title: 'Fuel',
        ataCode: 'ATA 28',
        icon: Icons.local_gas_station_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Fuel (ATA 28) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onFuelTap,
      ),
      _SubjectItemData(
        title: 'Hydraulics',
        ataCode: 'ATA 29',
        icon: Icons.water_drop_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Hydraulics (ATA 29) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onHydraulicsTap,
      ),
      _SubjectItemData(
        title: 'Ice and Rain',
        ataCode: 'ATA 30',
        icon: Icons.ac_unit_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Ice and Rain (ATA 30) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onIceAndRainTap,
      ),
      _SubjectItemData(
        title: 'Oxygen',
        ataCode: 'ATA 35',
        icon: Icons.air_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Oxygen (ATA 35) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onOxygenTap,
      ),
      _SubjectItemData(
        title: 'Pneumatics',
        ataCode: 'ATA 36',
        icon: Icons.waves_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Pneumatics (ATA 36) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onPneumaticsTap,
      ),
      _SubjectItemData(
        title: 'Indicating and Recording',
        ataCode: 'ATA 31',
        icon: Icons.dashboard_rounded,
        lockDescription:
            'Unlock the complete Airbus A320 Indicating and Recording (ATA 31) question bank, Study Mode, and timed Exam Mode.',
        onTap: widget.onIndicatingAndRecordingTap,
      ),
    ];

    return Stack(
      children: [
        // إضاءة محيطية علوية ناعمة باللون الأزرق السماوي
        Positioned(
          top: -100,
          left: -60,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  _accentBlue.withOpacity(0.20),
                  _accentCyan.withOpacity(0.05),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // خطوط HUD هندسية خفيفة في الخلفية
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: _CockpitGridPainter(),
            ),
          ),
        ),

        // تفعيل SafeArea بالكامل لحماية البانر العلوي وأسفل القائمة
        SafeArea(
          top: true,
          bottom: true,
          child: Column(
            children: [
              // البانر العلوي الثابت مع زرار الرجوع واسم الصفحة
              _buildTopBanner(),

              // قائمة الأقسام القابلة للتمرير
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(18.0, 14.0, 18.0, 28.0),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    // كارت الامتحان الشامل المميز في أعلى القائمة
                    _ExamHeroCard(
                      onTap: () => _handleProtectedSubjectTap(
                        title: 'A320 Full Exam',
                        description:
                            'Unlock the full 111-question comprehensive Airbus A320 checkride exam, Study Mode, and analytics.',
                        action: widget.onA320ExamTap,
                      ),
                      pulseController: _pulseController,
                      entranceController: _entranceController,
                    ),

                    const SizedBox(height: 18),

                    // عنوان فرعي أنيق يفصل الامتحان الشامل عن أنظمة الطائرة
                    Padding(
                      padding: const EdgeInsets.only(left: 4.0, bottom: 12.0),
                      child: Row(
                        children: [
                          Container(
                            width: 4,
                            height: 14,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [_accentCyan, _accentBlue],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'AIRCRAFT SYSTEMS',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.62),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // بناء جميع الأقسام الـ 16 بنفس الترتيب والأكشنز
                    ...List.generate(subjects.length, (index) {
                      final item = subjects[index];
                      final double start = (index * 0.03).clamp(0.0, 0.55);
                      final double end = (start + 0.45).clamp(0.0, 1.0);

                      final Animation<double> fadeAnim = CurvedAnimation(
                        parent: _entranceController,
                        curve: Interval(start, end, curve: Curves.easeOut),
                      );

                      return FadeTransition(
                        opacity: fadeAnim,
                        child: _SystemMenuCard(
                          title: item.title,
                          ataCode: item.ataCode,
                          icon: item.icon,
                          onTap: () => _handleProtectedSubjectTap(
                            title: item.title,
                            description: item.lockDescription,
                            action: item.onTap,
                          ),
                        ),
                      );
                    }),

                    // زرار Restore Purchases يظهر فقط للمستخدم غير المشترك
                    if (!_isPro) ...[
                      const SizedBox(height: 10.0),
                      Center(
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap:
                                _isRestoring ? null : _handleRestorePurchases,
                            borderRadius: BorderRadius.circular(10),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                                vertical: 10.0,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.restore_rounded,
                                    size: 16,
                                    color: Colors.white.withOpacity(0.65),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _isRestoring
                                        ? 'Restoring...'
                                        : 'Restore Purchases',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.65),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTopBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16.0, 10.0, 16.0, 12.0),
      decoration: BoxDecoration(
        color: const Color(0xFF060C18).withOpacity(0.82),
        border: Border(
          bottom: BorderSide(
            color: _accentCyan.withOpacity(0.14),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // زرار الرجوع على الشمال (يرجع خطوة لورا فوراً)
          _BackBannerButton(onTap: _handleBack),

          const SizedBox(width: 14),

          // اسم الصفحة والعنوان الفرعي
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'All Subjects',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'AIRBUS A320 • QUESTION BANK',
                  style: TextStyle(
                    color: _accentCyan.withOpacity(0.88),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          // شارة أنيقة على اليمين توضح حالة الحساب أو الطراز
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: _accentCyan.withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _accentCyan.withOpacity(0.26),
                width: 1,
              ),
            ),
            child: Text(
              _isPro ? 'PRO' : 'A320',
              style: const TextStyle(
                color: _accentCyan,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // PAYWALL SCREEN (AIRBUS GLASS COCKPIT THEME + LEGAL & CONTACT ACTIONS)
  // ===========================================================================
  Widget _buildPaywallScreen() {
    return Stack(
      children: [
        // إضاءة محيطية علوية ناعمة باللون الأزرق السماوي
        Positioned(
          top: -90,
          right: -50,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  _accentBlue.withOpacity(0.22),
                  _accentCyan.withOpacity(0.06),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // خطوط HUD هندسية خفيفة في الخلفية
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: _CockpitGridPainter(),
            ),
          ),
        ),

        SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isTablet = constraints.maxWidth >= 650;
              return CustomScrollView(
                physics: const ClampingScrollPhysics(),
                slivers: [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        isTablet ? 36 : 24,
                        12,
                        isTablet ? 36 : 24,
                        18,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 440),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Top Bar: Pro Badge + Close Button
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _accentCyan.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: _accentCyan.withOpacity(0.38),
                                      ),
                                    ),
                                    child: const Text(
                                      'LIFETIME PRO',
                                      style: TextStyle(
                                        color: _accentCyan,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                  ),
                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () =>
                                          setState(() => _showPaywall = false),
                                      borderRadius: BorderRadius.circular(20),
                                      child: Container(
                                        width: 34,
                                        height: 34,
                                        decoration: BoxDecoration(
                                          color: _cardSurface,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color:
                                                Colors.white.withOpacity(0.14),
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.close_rounded,
                                          color: Colors.white.withOpacity(0.72),
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const Spacer(flex: 2),

                              // Flight Deck Emblem & Headline
                              Center(
                                child: Container(
                                  width: 66,
                                  height: 66,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(19),
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [_accentCyan, _accentBlue],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: _accentCyan.withOpacity(0.32),
                                        blurRadius: 24,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.flight_takeoff_rounded,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 22),
                              const Text(
                                'A320 Quiz Prep Pro',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 27,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Master every A320 system & checkride bank. Pay once, own forever.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.70),
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w500,
                                  height: 1.35,
                                ),
                              ),

                              const SizedBox(height: 26),

                              // 5 Core App Features Card
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 18,
                                ),
                                decoration: BoxDecoration(
                                  color: _cardSurface.withOpacity(0.92),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: _accentCyan.withOpacity(0.24),
                                    width: 1.2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.35),
                                      blurRadius: 16,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    _buildPaywallFeatureLine(
                                      'Complete A320 Question Bank across all 16 ATA systems',
                                    ),
                                    const SizedBox(height: 14),
                                    _buildPaywallFeatureLine(
                                      'Full 111-Question Comprehensive A320 Checkride Exam',
                                    ),
                                    const SizedBox(height: 14),
                                    _buildPaywallFeatureLine(
                                      'Dual Training Modes: Interactive Study & Timed Exam',
                                    ),
                                    const SizedBox(height: 14),
                                    _buildPaywallFeatureLine(
                                      'Flagged Question Navigator & Wrong-Answer Review',
                                    ),
                                    const SizedBox(height: 14),
                                    _buildPaywallFeatureLine(
                                      'One-time unlock — all future question updates included',
                                    ),
                                  ],
                                ),
                              ),

                              const Spacer(flex: 3),
                              const SizedBox(height: 22),

                              // Lifetime Price Strip
                              Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: (_livePriceString == null &&
                                          !_isLoadingOfferings &&
                                          !kIsWeb)
                                      ? _loadLifetimeOffering
                                      : null,
                                  borderRadius: BorderRadius.circular(16),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                      vertical: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _cardElevated,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: _accentCyan.withOpacity(0.45),
                                        width: 1.4,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'Lifetime Access',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                              const SizedBox(height: 3),
                                              Text(
                                                'One-time purchase • No subscription',
                                                style: TextStyle(
                                                  color: Colors.white
                                                      .withOpacity(0.65),
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        if (_isLoadingOfferings)
                                          const SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                _accentCyan,
                                              ),
                                            ),
                                          )
                                        else if (_livePriceString != null)
                                          Text(
                                            _livePriceString!,
                                            style: const TextStyle(
                                              color: _accentCyan,
                                              fontSize: 21,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          )
                                        else
                                          const Text(
                                            'Once',
                                            style: TextStyle(
                                              color: _accentCyan,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 14),

                              // Primary CTA Button
                              GestureDetector(
                                onTap: _isPurchasing
                                    ? null
                                    : _handlePurchaseLifetime,
                                child: Container(
                                  height: 54,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    gradient: LinearGradient(
                                      colors: _isPurchasing
                                          ? [
                                              _accentCyan.withOpacity(0.65),
                                              _accentBlue.withOpacity(0.65),
                                            ]
                                          : [_accentCyan, _accentBlue],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: _accentBlue.withOpacity(0.38),
                                        blurRadius: 16,
                                        offset: const Offset(0, 6),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: _isPurchasing
                                        ? const SizedBox(
                                            width: 22,
                                            height: 22,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.3,
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Colors.white,
                                              ),
                                            ),
                                          )
                                        : Text(
                                            _livePriceString != null
                                                ? 'Unlock Lifetime • $_livePriceString'
                                                : 'Unlock Lifetime',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              letterSpacing: 0.3,
                                            ),
                                          ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 18),

                              // Paywall Footer Links: Restore Purchases | Privacy Policy | Terms of Use | Contact Us
                              Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 2,
                                runSpacing: 4,
                                children: [
                                  if (!_isPro) ...[
                                    _buildPaywallFooterAction(
                                      label: _isRestoring
                                          ? 'Restoring...'
                                          : 'Restore Purchases',
                                      onTap: _isRestoring
                                          ? () {}
                                          : _handleRestorePurchases,
                                    ),
                                    _buildPaywallDot(),
                                  ],
                                  _buildPaywallFooterAction(
                                    label: 'Privacy Policy',
                                    onTap: () async {
                                      await widget.onPrivacyPolicyTap?.call();
                                    },
                                  ),
                                  _buildPaywallDot(),
                                  _buildPaywallFooterAction(
                                    label: 'Terms of Use',
                                    onTap: () async {
                                      await widget.onTermsOfUseTap?.call();
                                    },
                                  ),
                                  _buildPaywallDot(),
                                  _buildPaywallFooterAction(
                                    label: 'Contact Us',
                                    onTap: () async {
                                      await widget.onContactUsTap?.call();
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPaywallFeatureLine(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: _accentCyan.withOpacity(0.14),
            shape: BoxShape.circle,
            border: Border.all(color: _accentCyan.withOpacity(0.45)),
          ),
          child: const Icon(
            Icons.check_rounded,
            color: _accentCyan,
            size: 13,
          ),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaywallFooterAction({
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.62),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaywallDot() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Text(
        '•',
        style: TextStyle(
          color: _accentCyan.withOpacity(0.4),
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _BackBannerButton extends StatefulWidget {
  final Future<void> Function() onTap;

  const _BackBannerButton({required this.onTap});

  @override
  State<_BackBannerButton> createState() => _BackBannerButtonState();
}

class _BackBannerButtonState extends State<_BackBannerButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: () async => await widget.onTap(),
      child: AnimatedScale(
        scale: _isPressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            color: _isPressed
                ? const Color(0xFF38BDF8).withOpacity(0.18)
                : Colors.white.withOpacity(0.06),
            border: Border.all(
              color: _isPressed
                  ? const Color(0xFF38BDF8).withOpacity(0.65)
                  : Colors.white.withOpacity(0.14),
              width: 1.1,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
      ),
    );
  }
}

class _ExamHeroCard extends StatefulWidget {
  final Future Function()? onTap;
  final AnimationController pulseController;
  final AnimationController entranceController;

  const _ExamHeroCard({
    required this.onTap,
    required this.pulseController,
    required this.entranceController,
  });

  @override
  State<_ExamHeroCard> createState() => _ExamHeroCardState();
}

class _ExamHeroCardState extends State<_ExamHeroCard> {
  bool _isPressed = false;

  static const Color _accentCyan = Color(0xFF38BDF8);
  static const Color _accentBlue = Color(0xFF2563EB);

  @override
  Widget build(BuildContext context) {
    final Animation<double> fade = CurvedAnimation(
      parent: widget.entranceController,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
    );

    return FadeTransition(
      opacity: fade,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: () async {
          if (widget.onTap != null) {
            await widget.onTap!();
          }
        },
        child: AnimatedScale(
          scale: _isPressed ? 0.975 : 1.0,
          duration: const Duration(milliseconds: 130),
          curve: Curves.easeOutQuad,
          child: AnimatedBuilder(
            animation: widget.pulseController,
            builder: (context, child) {
              final double glowOpacity =
                  0.18 + (widget.pulseController.value * 0.14);
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF0F2547),
                      Color(0xFF0B1933),
                      Color(0xFF081226),
                    ],
                  ),
                  border: Border.all(
                    color: _isPressed
                        ? _accentCyan.withOpacity(0.85)
                        : _accentCyan.withOpacity(0.45),
                    width: 1.4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _accentBlue.withOpacity(glowOpacity),
                      blurRadius: 20,
                      spreadRadius: 1,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.45),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: child,
              );
            },
            child: Row(
              children: [
                // أيقونة الامتحان الشامل داخل مربع متدرج
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [_accentCyan, _accentBlue],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: _accentCyan.withOpacity(0.35),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.workspace_premium_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),

                const SizedBox(width: 15),

                // النصوص
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: _accentCyan.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'COMPREHENSIVE TEST',
                          style: TextStyle(
                            color: _accentCyan,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'A320 Full Exam',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Mixed questions across all A320 systems',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.72),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // دائرة السهم
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.09),
                    border: Border.all(
                      color: _accentCyan.withOpacity(0.35),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_rounded,
                    color: _accentCyan,
                    size: 18,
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

class _SystemMenuCard extends StatefulWidget {
  final String title;
  final String ataCode;
  final IconData icon;
  final Future Function()? onTap;

  const _SystemMenuCard({
    required this.title,
    required this.ataCode,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_SystemMenuCard> createState() => _SystemMenuCardState();
}

class _SystemMenuCardState extends State<_SystemMenuCard> {
  bool _isPressed = false;

  static const Color _accentCyan = Color(0xFF38BDF8);
  static const Color _cardSurface = Color(0xFF0C172B);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11.0),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: () async {
          if (widget.onTap != null) {
            await widget.onTap!();
          }
        },
        child: AnimatedScale(
          scale: _isPressed ? 0.98 : 1.0,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOutQuad,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 15.0,
              vertical: 14.0,
            ),
            decoration: BoxDecoration(
              color: _isPressed
                  ? const Color(0xFF122340)
                  : _cardSurface.withOpacity(0.88),
              borderRadius: BorderRadius.circular(17),
              border: Border.all(
                color: _isPressed
                    ? _accentCyan.withOpacity(0.55)
                    : Colors.white.withOpacity(0.08),
                width: 1.1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.28),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                // أيقونة السيستم داخل حاوية زجاجية أنيقة
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: _accentCyan.withOpacity(0.09),
                    border: Border.all(
                      color: _accentCyan.withOpacity(0.20),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    widget.icon,
                    color: _accentCyan,
                    size: 21,
                  ),
                ),

                const SizedBox(width: 14),

                // اسم السيستم + رقم الـ ATA
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        widget.ataCode,
                        style: TextStyle(
                          color: _accentCyan.withOpacity(0.72),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.9,
                        ),
                      ),
                    ],
                  ),
                ),

                // سهم الدخول
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.04),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: _isPressed
                        ? _accentCyan
                        : Colors.white.withOpacity(0.45),
                    size: 13.5,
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

class _SubjectItemData {
  final String title;
  final String ataCode;
  final IconData icon;
  final String lockDescription;
  final Future Function()? onTap;

  const _SubjectItemData({
    required this.title,
    required this.ataCode,
    required this.icon,
    required this.lockDescription,
    required this.onTap,
  });
}

class _CockpitGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint linePaint = Paint()
      ..color = const Color(0xFF38BDF8).withOpacity(0.03)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const double step = 44.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
