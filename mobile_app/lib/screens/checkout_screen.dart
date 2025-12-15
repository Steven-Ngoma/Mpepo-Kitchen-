import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/cart_manager.dart';
import 'receipt_screen.dart';

class CheckoutScreen extends StatefulWidget {
  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _discountController = TextEditingController();
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'Checkout',
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.white,
        elevation: 5,
      ),
      body: Consumer<CartManager>(
        builder: (context, cartManager, child) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Order Summary
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order Summary',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 16),
                        ...cartManager.items.map((item) => Padding(
                          padding: EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  '${item.product.name} x${item.quantity}',
                                  style: GoogleFonts.poppins(fontSize: 14),
                                ),
                              ),
                              Text(
                                'K ${item.totalWithTax.toStringAsFixed(2)}',
                                style: GoogleFonts.poppins(fontSize: 14),
                              ),
                            ],
                          ),
                        )).toList(),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                
                // Discount Section
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Apply Discount',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _discountController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: 'Discount %',
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: () {
                                final discount = double.tryParse(_discountController.text) ?? 0.0;
                                cartManager.setDiscount(discount);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orangeAccent[700],
                              ),
                              child: Text('Apply', style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                
                // Payment Summary
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Subtotal:', style: GoogleFonts.poppins(fontSize: 14)),
                            Text('K ${cartManager.subtotal.toStringAsFixed(2)}', 
                                 style: GoogleFonts.poppins(fontSize: 14)),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Tax:', style: GoogleFonts.poppins(fontSize: 14)),
                            Text('K ${cartManager.totalTax.toStringAsFixed(2)}', 
                                 style: GoogleFonts.poppins(fontSize: 14)),
                          ],
                        ),
                        if (cartManager.discountAmount > 0) ...[
                          SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Discount (${cartManager.discountPercentage}%):', 
                                   style: GoogleFonts.poppins(fontSize: 14)),
                              Text('-K ${cartManager.discountAmount.toStringAsFixed(2)}', 
                                   style: GoogleFonts.poppins(fontSize: 14, color: Colors.orangeAccent)),
                            ],
                          ),
                        ],
                        Divider(thickness: 2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total:', 
                                 style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                            Text('K ${cartManager.finalTotal.toStringAsFixed(2)}', 
                                 style: GoogleFonts.poppins(
                                   fontSize: 18, 
                                   fontWeight: FontWeight.bold,
                                   color: Colors.orangeAccent[700]
                                 )),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30),
                
                // Complete Order Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isProcessing ? null : () => _processOrder(cartManager),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orangeAccent[700],
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _isProcessing
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            'Complete Order',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _processOrder(CartManager cartManager) async {
    setState(() {
      _isProcessing = true;
    });

    // Simulate processing delay
    await Future.delayed(Duration(seconds: 2));

    // Generate receipt data
    final receiptData = {
      'items': cartManager.items,
      'subtotal': cartManager.subtotal,
      'tax': cartManager.totalTax,
      'discount': cartManager.discountAmount,
      'total': cartManager.finalTotal,
      'timestamp': DateTime.now(),
    };

    setState(() {
      _isProcessing = false;
    });

    // Navigate to receipt screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ReceiptScreen(receiptData: receiptData),
      ),
    );

    // Clear cart
    cartManager.clear();
  }

  @override
  void dispose() {
    _discountController.dispose();
    super.dispose();
  }
}