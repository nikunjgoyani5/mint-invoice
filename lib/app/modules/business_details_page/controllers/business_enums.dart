part of 'business_details_page_controller.dart';

enum BusinessSize {
  one('1'),
  twoToFourm('2 - 4'),
  fiveToNine('5 - 9'),
  tenToTwenty('10 - 20'),
  twentyPlus('20+');

  const BusinessSize(this.name);
  final String name;

  int get min {
    switch (this) {
      case BusinessSize.one:
        return 1;
      case BusinessSize.twoToFourm:
        return 2;
      case BusinessSize.fiveToNine:
        return 5;
      case BusinessSize.tenToTwenty:
        return 10;
      case BusinessSize.twentyPlus:
        return 20;
    }
  }

  int? get max {
    switch (this) {
      case BusinessSize.one:
        return 1;
      case BusinessSize.twoToFourm:
        return 4;
      case BusinessSize.fiveToNine:
        return 9;
      case BusinessSize.tenToTwenty:
        return 20;
      case BusinessSize.twentyPlus:
        return null;
    }
  }
}

enum BusinessRevenue {
  br5('< *5,000'),
  br10('*5,000 - *10,000'),
  br50('*10,000 - *50,000'),
  br100('*50,000 - *100,000'),
  br250('*100,000 - *25,0000'),
  br250plus('*250,000+'),
  brPreferNotToAnswer('Prefer not to answer');

  const BusinessRevenue(this.name);
  final String name;

  int? get min {
    switch (this) {
      case BusinessRevenue.br5:
        return 0;
      case BusinessRevenue.br10:
        return 5000;
      case BusinessRevenue.br50:
        return 10000;
      case BusinessRevenue.br100:
        return 50000;
      case BusinessRevenue.br250:
        return 100000;
      case BusinessRevenue.br250plus:
        return 250000;
      case BusinessRevenue.brPreferNotToAnswer:
        return null;
    }
  }

  int? get max {
    switch (this) {
      case BusinessRevenue.br5:
        return 5000;
      case BusinessRevenue.br10:
        return 10000;
      case BusinessRevenue.br50:
        return 50000;
      case BusinessRevenue.br100:
        return 100000;
      case BusinessRevenue.br250:
        return 250000;
      case BusinessRevenue.br250plus:
        return null;
      case BusinessRevenue.brPreferNotToAnswer:
        return null;
    }
  }
}
