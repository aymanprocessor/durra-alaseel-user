import 'dart:async';

import 'package:carbo/base/design_system/carbo_ds.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

import '../../../languages/strings.dart';
import '../controller/wallet_controller.dart';

class WalletPaymentWebviewScreen extends StatefulWidget {
  const WalletPaymentWebviewScreen({super.key});

  @override
  State<WalletPaymentWebviewScreen> createState() =>
      _WalletPaymentWebviewScreenState();
}

class _WalletPaymentWebviewScreenState extends State<WalletPaymentWebviewScreen> {
  late final String paymentUrl;
  late final String invoiceId;
  InAppWebViewController? _webViewController;
  Timer? _paidCheckTimer;
  Timer? _closeTimer;
  final RxInt _secondsLeft = 0.obs;

  @override
  void initState() {
    super.initState();
    final arguments = Get.arguments;
    paymentUrl = arguments is Map<String, dynamic>
        ? (arguments['url']?.toString() ?? '')
        : '';
    invoiceId = arguments is Map<String, dynamic>
        ? (arguments['invoiceId']?.toString() ?? '')
        : '';
    _paidCheckTimer = Timer.periodic(const Duration(seconds: 2), (_) => _checkPaid());
  }

  @override
  void dispose() {
    _paidCheckTimer?.cancel();
    _closeTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkPaid() async {
    final result = await _webViewController?.evaluateJavascript(
      source: "document.body ? document.body.innerText.includes('Invoice Paid') : false",
    );
    if (result == true && _closeTimer == null) {
      _paidCheckTimer?.cancel();
      _secondsLeft.value = 10;
      _closeTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        _secondsLeft.value--;
        if (_secondsLeft.value <= 0) {
          timer.cancel();
          _startPolling();
          if (mounted) Navigator.of(context).pop();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _startPolling();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Wallet Payment'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              _startPolling();
              Navigator.of(context).pop();
            },
          ),
        ),
        body: paymentUrl.isEmpty
            ? const Center(child: Text('Payment URL not found'))
            : Column(
                children: [
                  Expanded(
                    child: InAppWebView(
                      initialUrlRequest: URLRequest(url: WebUri(paymentUrl)),
                      onWebViewCreated: (controller) => _webViewController = controller,
                    ),
                  ),
                  Obx(() => _secondsLeft.value > 0
                      ? Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(CarboSpacing.x4),
                          color: CarboColors.primary,
                          child: SafeArea(
                            top: false,
                            child: Text(
                              Strings.closingInSeconds.trParams({'s': '${_secondsLeft.value}'}),
                              textAlign: TextAlign.center,
                              style: CarboTypography.buttonLabel,
                            ),
                          ),
                        )
                      : const SizedBox.shrink()),
                ],
              ),
      ),
    );
  }

  void _startPolling() {
    if (Get.isRegistered<WalletController>()) {
      final controller = Get.find<WalletController>();
      if (invoiceId.isNotEmpty) controller.verifyRecharge(invoiceId);
      controller.startPollingAfterPayment();
    }
  }
}
