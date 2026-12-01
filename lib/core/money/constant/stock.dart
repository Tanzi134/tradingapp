import '../money.dart';

class StockInfo {
  const StockInfo(this.symbol,this.name,this.startingprice);

  final String symbol;
  final String name;
  final Money startingprice;
}

const allStocks =  <StockInfo>[
  StockInfo('RELIANCE', 'Reliance Industries', Money(290000)),
  StockInfo('TCS', 'Tata Consultancy Services', Money(400000)),
  StockInfo('INFY', 'Infosys', Money(180000)),
  StockInfo('HDFCBANK', 'HDFC Bank', Money(165000)),
  StockInfo('ICICIBANK', 'ICICI Bank', Money(125000)),
  StockInfo('SBIN', 'State Bank of India', Money(80000)),
  StockInfo('ITC', 'ITC Ltd', Money(47000)),
  StockInfo('LT', 'Larsen & Toubro', Money(360000)),
  StockInfo('BHARTIARTL', 'Bharti Airtel', Money(160000)),
  StockInfo('AXISBANK', 'Axis Bank', Money(115000)),  
];
const startingBalance = Money(1000000);