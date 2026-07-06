enum InvoiceStatus {
  invoice('All'),
  estimate('Paid'),
  deliveryNote('Unpaid');

  final String name;
  const InvoiceStatus(this.name);
}
