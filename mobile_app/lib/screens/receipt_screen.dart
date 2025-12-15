import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/cart_item.dart';

class ReceiptScreen extends StatelessWidget {
  final Map<String, dynamic> receiptData;

  const ReceiptScreen({Key? key, required this.receiptData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = receiptData['items'] as List<CartItem>;
    final timestamp = receiptData['timestamp'] as DateTime;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'Receipt',
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.orangeAccent[700],
        foregroundColor: Colors.white,
        elevation: 5,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Header
                Text(
                  'MPEPO KITCHEN',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Point of Sale Receipt',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 20),
                
                // Date & Time
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Date:', style: GoogleFonts.poppins(fontSize: 12)),
                    Text(
                      '${timestamp.day}/${timestamp.month}/${timestamp.year}',
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Time:', style: GoogleFonts.poppins(fontSize: 12)),
                    Text(
                      '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}',
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Divider(),
                
                // Items
                ...items.map((item) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item.product.name,
                              style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
                            ),
                          ),
                          Text(
                            'x${item.quantity}',
                            style: GoogleFonts.poppins(fontSize: 12),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'K${item.product.priceWithTax.toStringAsFixed(2)} each',
                            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                          ),
                          Text(
                            'K${item.totalWithTax.toStringAsFixed(2)}',
                            style: GoogleFonts.poppins(fontSize: 14),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                    ],
                  ),
                )).toList(),
                
                Divider(),
                
                // Totals
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Subtotal:', style: GoogleFonts.poppins(fontSize: 14)),
                    Text('K${receiptData['subtotal'].toStringAsFixed(2)}', 
                         style: GoogleFonts.poppins(fontSize: 14)),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Tax:', style: GoogleFonts.poppins(fontSize: 14)),
                    Text('K${receiptData['tax'].toStringAsFixed(2)}', 
                         style: GoogleFonts.poppins(fontSize: 14)),
                  ],
                ),
                if (receiptData['discount'] > 0) ...[
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Discount:', style: GoogleFonts.poppins(fontSize: 14)),
                      Text('-K${receiptData['discount'].toStringAsFixed(2)}', 
                           style: GoogleFonts.poppins(fontSize: 14, color: Colors.green)),
                    ],
                  ),
                ],
                SizedBox(height: 8),
                Divider(thickness: 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('TOTAL:', 
                         style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('K${receiptData['total'].toStringAsFixed(2)}', 
                         style: GoogleFonts.poppins(
                           fontSize: 18, 
                           fontWeight: FontWeight.bold,
                           color: Colors.orangeAccent[700]
                         )),
                  ],
                ),
                SizedBox(height: 20),
                
                Text(
                  'Thank you for your business!',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.orangeAccent[700],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Receipt #${timestamp.millisecondsSinceEpoch.toString().substring(8)}',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(20),
        child: ElevatedButton(
          onPressed: () {
            Navigator.popUntil(context, (route) => route.isFirst);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orangeAccent[700],
            padding: EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            'New Order',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}