import 'dart:js_interop';
import 'package:web/web.dart' as web;

bool openHtmlInvoiceForPrint(String invoiceHtml) {
  final blob = web.Blob(
    [invoiceHtml.toJS].toJS,
    web.BlobPropertyBag(type: 'text/html'),
  );
  final url = web.URL.createObjectURL(blob);
  web.window.open(url, '_blank');
  Future.delayed(const Duration(seconds: 5), () => web.URL.revokeObjectURL(url));
  return true;
}
