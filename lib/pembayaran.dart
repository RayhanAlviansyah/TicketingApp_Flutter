import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'buktiPembayaran.dart';
import 'package:intl/intl.dart';


class Pembayaran extends StatefulWidget {
  Pembayaran({super.key, required this.hargaterpilih, required this.ticket_terpilih, required this.tingkat_terpilih});

  var ticket_terpilih;
  var tingkat_terpilih;
  int hargaterpilih;

  @override
  State<Pembayaran> createState() => _PembayaranState();
}

class _PembayaranState extends State<Pembayaran> {
  @override
  Widget build(BuildContext context) {
    void _showCashDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Header
            Row(
              children: [
                Text(
                  "Pembayaran Tunai",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.blueAccent,
                  ),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(Icons.clear_rounded, size: 18),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            /// Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                color: Colors.grey.shade100,
                padding: EdgeInsets.all(16),
                child: Image.asset(
                  'assets/images/Duit.png',
                  height: 90,
                  width: 90,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 20),

            /// Title
            Text(
              "Pembayaran Tunai",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 8),

            /// Description
            Text(
              "Jika pembayaran telah diterima, klik\n"
              "button konfirmasi pembayaran untuk\n"
              "menyelesaikan transaksi",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 20),

            /// Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Buktipembayaran(
                          hargaterpilih: widget.hargaterpilih,
                          ticket_terpilih: widget.ticket_terpilih,
                          tingkat_terpilih: widget.tingkat_terpilih,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    "Konfirmasi Pembayaran",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

void _showKreditDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Header
            Row(
              children: [
                Text(
                  "Pembayaran Kartu Kredit",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.blueAccent,
                  ),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(Icons.clear_rounded, size: 18),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            /// Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                color: Colors.grey.shade100,
                padding: EdgeInsets.all(16),
                child: Image.asset(
                  'assets/images/Kartu.png',
                  height: 90,
                  width: 90,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 20),


        Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "8810 7766 1234 9876",
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        SizedBox(width: 12),
        GestureDetector(
          onTap: () {
            Clipboard.setData(
              ClipboardData(text: "8810 7766 1234 9876"),
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Nomor berhasil disalin", style: GoogleFonts.poppins(),)),
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Icon(Icons.copy, color: Colors.blue, size: 18),
                SizedBox(width: 4),
                Text(
                  "Salin",
                  style: GoogleFonts.poppins(
                    color: Colors.blue,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),

            SizedBox(height: 20),

            /// Title
            Text(
              "Transfer Pembayaran",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),  
            SizedBox(height: 8),
            


            /// Description
            Text(
              "Pastikan nominal dan tujuan\n"
              "pembayaran sudah benar sebelum\n"
              "melanjutkan",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 20),

            /// Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: GestureDetector(
                    onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Buktipembayaran(
                          hargaterpilih: widget.hargaterpilih,
                          ticket_terpilih: widget.ticket_terpilih,
                          tingkat_terpilih: widget.tingkat_terpilih,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    "Konfirmasi Pembayaran",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

void _showQrisDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Header
            Row(
              children: [
                Text(
                  "Pembayaran QRIS",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.blueAccent,
                  ),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(Icons.clear_rounded, size: 18),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            /// Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                color: Colors.grey.shade100,
                padding: EdgeInsets.all(16),
                child: Image.asset(
                  'assets/images/QR.png',
                  height: 90,
                  width: 90,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 20),

            /// Title
            Text(
              "Scan QR untuk Membayar",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 8),

            /// Description
            Text(
              "Gunakan aplikasi e-wallet atau mobile\n"
              "banking untuk scan QR di atas dan\n"
              "selesaikan pembayaran",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 20),

            /// Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Buktipembayaran(
                          hargaterpilih: widget.hargaterpilih,
                          ticket_terpilih: widget.ticket_terpilih,
                          tingkat_terpilih: widget.tingkat_terpilih,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    "Konfirmasi Pembayaran",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}




    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("Pembayaran",
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(
          horizontal: 20,
          vertical: 10
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset("assets/images/i.png"),
                        margin: EdgeInsets.symmetric(horizontal:10),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Total tagihan",
                          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),),
                          Text("Rp ${NumberFormat('#,###', 'id_ID').format(widget.hargaterpilih)}",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 25),)
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Nama Pesanan",
                          style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[500]),),
                          Text("${widget.ticket_terpilih} - ${widget.tingkat_terpilih}",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14),)
                        ],
                      ),
                  SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Tanggal",
                          style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[500]),),
                          Text(DateFormat("dd MMMM yyyy").format(DateTime.now()),
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14),)
                        ],
                      )
                ],
              ),
            ),

            SizedBox(height: 20,),
            Text("Metode Pembayaran",
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey[600]),),

            SizedBox(height: 20,),
            GestureDetector(
              onTap: () {
                _showCashDialog(context);
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Row(
                  children: [
                        Container(
                          height: 30,
                          width: 30,
                          child: Image.asset("assets/images/i(1).png"),
                          margin: EdgeInsets.symmetric(horizontal: 10),
                        ),
                        Text("Tunai (Cash)",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 15),),
                        Spacer(),
                        Icon(Icons.arrow_forward_ios, color: Colors.grey[500],),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20,),
            GestureDetector(
              onTap: () {
                _showKreditDialog(context);
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                        Container(
                          height: 30,
                          width: 30,
                          child: Image.asset("assets/images/svg.png"),
                          margin: EdgeInsets.symmetric(horizontal: 10),
                        ),
                        Text("kartu kredit",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 15),),
                        Spacer(),
                        Icon(Icons.arrow_forward_ios, color: Colors.grey[500],),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20,),
            GestureDetector(
              onTap: () {
                _showQrisDialog(context);
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                        Container(
                          height: 30,
                          width: 30,
                          child: Image.asset("assets/images/i(2).png"),
                          margin: EdgeInsets.symmetric(horizontal: 10),
                        ),
                        Text("QRIS / QR Pay",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 15),),
                        Spacer(),
                        Icon(Icons.arrow_forward_ios, color: Colors.grey[500],),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20,),
            Text("Punya Pertanyaan?",
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey[600]),),

            SizedBox(height: 20,),
            Container(
              
              padding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.blueAccent, width: 2)),
                        child: Icon(Icons.question_mark_rounded, color: Colors.blueAccent,),
                        margin: EdgeInsets.symmetric(horizontal: 10),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text("Hubungi Admin untuk bantuan pembayaran",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 15),),
                      Text("pembayaran",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 15),),
                        ],
                      )
                ],
              ),
            ),
          ],
        ),),
    );
  }
}