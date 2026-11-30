class Cashier {
  final int _n;
  final int _discount;
  final Map<int, int> _priceMap = {};
  int _customerCount = 0;

  Cashier(int n, int discount, List<int> products, List<int> prices)
      : _n = n,
        _discount = discount {
    for (int i = 0; i < products.length; i++) {
      _priceMap[products[i]] = prices[i];
    }
  }

  double getBill(List<int> product, List<int> amount) {
    _customerCount++;
    int subtotal = 0;

    for (int i = 0; i < product.length; i++) {
      int unitPrice = _priceMap[product[i]] ?? 0;
      subtotal += unitPrice * amount[i];
    }

    if (_customerCount % _n == 0) {
      return subtotal * ((100 - _discount) / 100.0);
    }

    return subtotal.toDouble();
  }
}