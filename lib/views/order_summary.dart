import 'package:flutter/material.dart';
import 'package:from_css_color/from_css_color.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/views/payment_method.dart';
import 'package:sewa_lapangan/widgets/button.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order Summary",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        centerTitle: true,
        elevation: 1,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.transparent,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 30, vertical: 20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Basketball Court A",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Indoor || Air Conditioned",
                    style: GoogleFonts.poppins(fontSize: 12),
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(Icons.calendar_month_outlined),
                      Text(
                        "Date",
                        style: GoogleFonts.poppins(
                          color: fromCssColor("#4B5563"),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "Monday, Apr 30",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 30,
                    child: Center(
                      child: Divider(thickness: 1, color: Colors.black),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.hourglass_top_sharp),
                      Text(
                        "Duration",
                        style: GoogleFonts.poppins(
                          color: fromCssColor("#4B5563"),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "2 Hours",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 30,
                    child: Center(
                      child: Divider(thickness: 1, color: Colors.black),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.discount_rounded),
                      Text(
                        "Price per Hour",
                        style: GoogleFonts.poppins(
                          color: fromCssColor("#4B5563"),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "Rp. 50.000",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        "Subtotal (2 hours)",
                        style: GoogleFonts.poppins(fontSize: 12),
                      ),
                      Spacer(),
                      Text(
                        "Rp. 50.000",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        "Service Fee",
                        style: GoogleFonts.poppins(fontSize: 12),
                      ),
                      Spacer(),
                      Text(
                        "Rp. 5.000",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Text(
                        "Total",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "Rp. 105.000",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.info),
                      Text(
                        "Booking Policy",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text("Free cancellation up to 5 hours before your booking time. Equipment rental available on-site.", 
                    style: GoogleFonts.poppins(
                      color: fromCssColor("#4B5563"),
                      fontSize: 12, 
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            CustomButton(
              textButton: "Choose Payment Method", 
              onPressed: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (context) => PaymentMethod()
                  ),
                );
              }
            ),
          ],
        ),
      ),
    );
  }
}
