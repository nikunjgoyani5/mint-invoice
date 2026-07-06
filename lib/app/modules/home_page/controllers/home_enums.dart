part of 'home_page_controller.dart';

enum Types {
  invoice('Invoice'),
  estimate('Estimate'),
  deliveryNote('Delivery Note'),
  posBills('POS Bills');

  final String name;

  const Types(this.name);

  Widget get icon {
    switch (this) {
      case Types.invoice:
        return Assets.icons.invoice.svg();
      case Types.estimate:
        return Assets.icons.estimate.svg();
      case Types.deliveryNote:
        return Assets.icons.deliveryNote.svg();
      case Types.posBills:
        return Assets.icons.icPos.svg();
    }
  }
}

enum InvoiceFilter {
  all('All'),
  outstanding('Outstanding'),
  paid('Paid');
  // overDue('Over Due'),
  // draft('Draft');

  final String name;

  const InvoiceFilter(this.name);
}

enum EstimateFilter {
  all('All'),
  uncheked('Unchecked'),
  checked('Checked');
  // draft('Draft');

  final String name;

  const EstimateFilter(this.name);
}

enum DeliveryNoteFilter {
  all('All'),
  delivered('Delivered'),
  unDelivered('Undelivered'),
  draft('Draft');

  final String name;

  const DeliveryNoteFilter(this.name);
}

enum DashboardFilter {
  calendar('Calendar'),
  invoice('Invoice'),
  estimate('Estimate'),
  deliveryNote('Delivery Note'),
  expenss('Expense'),
  purchase('Purchase');

  final String name;

  const DashboardFilter(this.name);
}

enum DashboardTab {
  invoice('Invoice'),
  estimate('Estimate'),
  more('More');

  const DashboardTab(this.name);

  final String name;
}
