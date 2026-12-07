/// Centralised route names for the app's named GetX routes.
///
/// Use these constants with `Get.toNamed(...)` instead of hard-coded strings.
abstract class Routes {
  Routes._();

  // Root / auth
  static const signin = '/signin';
  static const home = '/home';
  static const dashboard = '/dashboard';

  // Sales
  static const salesForm = '/sales-form';
  static const salesView = '/sales-view';
  static const salesReturnForm = '/sales-return-form';
  static const salesOrderForm = '/sales-order-form';
  static const creditSalesForm = '/credit-sales-form';

  // Purchases
  static const purchasesForm = '/purchases-form';
  static const purchasesView = '/purchases-view';
  static const purchasesReturnForm = '/purchases-return-form';
  static const purchaseOrderForm = '/purchase-order-form';
  static const creditPurchasesForm = '/credit-purchases-form';

  // Cash & bank
  static const receiptForm = '/receipt-form';
  static const receiptViewer = '/receipt-viewer';
  static const paymentForm = '/payment-form';
  static const bankAccount = '/bank-account';

  // Accounting
  static const journalForm = '/journal-form';
  static const inventoryTransferForm = '/inventory-transfer-form';
  static const interAccountTransferForm = '/inter-account-transfer-form';
  static const voucherListing = '/voucher-listing';
  static const chartOfAccounts = '/chart-of-accounts';
  static const accountGroup = '/account-group';
  static const interAccountTable = '/inter-account-table';
  static const voucherViewer = '/voucher-viewer';

  // Items
  static const multiCreateItem = '/multi-create-item';

  // Users
  static const editUser = '/edit-user';

  // People
  static const customerPreview = '/customer-preview';
  static const supplierPreview = '/supplier-preview';

  // Reports
  static const detailedSalesReport = '/detailed-sales-report';
  static const detailedPurchasesReport = '/detailed-purchases-report';
  static const reportBySales = '/report-by-sales';
  static const itemWithQuantity = '/item-with-quantity';

  /// Generic host for pages whose widget is built dynamically at the call
  /// site. The already-built [Widget] is passed via `arguments`.
  static const host = '/host';
}
