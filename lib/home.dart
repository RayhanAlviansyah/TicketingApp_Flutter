import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pembayaran.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {

  var ticket1 = "Ticket Untuk Dewasa";
  var ticket2 = "Ticket Untuk Anak";
  var tingkat1 = "Reguler";
  var tingkat2 = "VIP";
  int harga1 = 300000;
  int harga2 = 450000;
  int harga3 = 150000;
  int harga4 = 250000;

  int hargaterpilih = 0;
  var ticket_terpilih = "";
  var tingkat_terpilih = "";

  _setTicketSatu(){
    setState(() {
      hargaterpilih = harga1;
      ticket_terpilih = ticket1;
      tingkat_terpilih = tingkat1;
    });
  }

  _setTicketDua(){
    setState(() {
      hargaterpilih = harga2;
      ticket_terpilih = ticket1;
      tingkat_terpilih = tingkat2;
    });
  }

  _setTicketTiga(){
    setState(() {
      hargaterpilih = harga3;
      ticket_terpilih = ticket2;
      tingkat_terpilih = tingkat1;
    });
  }

  _setTicketEmpat(){
    setState(() {
      hargaterpilih = harga4;
      ticket_terpilih = ticket2;
      tingkat_terpilih = tingkat2;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        centerTitle: true,
        title: Text('Ticketing App',
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),),
      ),

      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(
                height: 140,
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 12),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Tiket untuk dewasa",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 18),
                      ),
                      SizedBox(height: 5,),
                      Text("Reguler", 
                      style: GoogleFonts.poppins(color: Colors.grey,fontWeight: FontWeight.w500, fontSize: 12),),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("Rp 300.000",
                          style: GoogleFonts.poppins(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 20
                          ),
                          ),
                          GestureDetector(
                            onTap: () {
                              _setTicketSatu();
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Pembayaran(hargaterpilih: hargaterpilih, ticket_terpilih: ticket_terpilih, tingkat_terpilih: tingkat_terpilih)));
                            },
        
                            child: Container(
                              height: 40,
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.blueAccent,                          
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.shopping_bag_rounded, color: Colors.white,
                                    ),
                                    SizedBox(width: 5,),
                                    Text("Beli", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),)
                                  ],
                                ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
              );
        }
        // child: Center(
        //   child: Column(
        //     mainAxisAlignment: MainAxisAlignment.start,
        //     children: [
        //       Container(
        //         height: 140,
        //         width: double.infinity,
        //         margin: EdgeInsets.symmetric(vertical: 12),
        //         padding: EdgeInsets.all(20),
        //         decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(20),
        //           color: Colors.white),
        //           child: Column(
        //             crossAxisAlignment: CrossAxisAlignment.start,
        //             children: [
        //               Text("Tiket untuk dewasa",
        //               style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 18),
        //               ),
        //               SizedBox(height: 5,),
        //               Text("Reguler", 
        //               style: GoogleFonts.poppins(color: Colors.grey,fontWeight: FontWeight.w500, fontSize: 12),),
        //               SizedBox(height: 10,),
        //               Row(
        //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                 crossAxisAlignment: CrossAxisAlignment.end,
        //                 children: [
        //                   Text("Rp 300.000",
        //                   style: GoogleFonts.poppins(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 20
        //                   ),
        //                   ),
        //                   GestureDetector(
        //                     onTap: () {
        //                       _setTicketSatu();
        //                       Navigator.push(context, MaterialPageRoute(builder: (context) => Pembayaran(hargaterpilih: hargaterpilih, ticket_terpilih: ticket_terpilih, tingkat_terpilih: tingkat_terpilih)));
        //                     },
        
        //                     child: Container(
        //                       height: 40,
        //                       padding: EdgeInsets.symmetric(horizontal: 20),
        //                       decoration: BoxDecoration(
        //                         borderRadius: BorderRadius.circular(20),
        //                         color: Colors.blueAccent,                          
        //                         ),
        //                         child: Row(
        //                           children: [
        //                             Icon(Icons.shopping_bag_rounded, color: Colors.white,
        //                             ),
        //                             SizedBox(width: 5,),
        //                             Text("Beli", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),)
        //                           ],
        //                         ),
        //                     ),
        //                   )
        //                 ],
        //               )
        //             ],
        //           ),
        //       ),
              
        //       Container(
        //         height: 140,
        //         width: double.infinity,
        //         margin: EdgeInsets.symmetric(vertical: 12),
        //         padding: EdgeInsets.all(20),
        //         decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(20),
        //           color: Colors.white),
        //           child: Column(
        //             crossAxisAlignment: CrossAxisAlignment.start,
        //             children: [
        //               Text("Tiket untuk dewasa",
        //               style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 18),
        //               ),
        //               SizedBox(height: 5,),
        //               Text("VIP", 
        //               style: GoogleFonts.poppins(color: Colors.grey,fontWeight: FontWeight.w500, fontSize: 12),),
        //               SizedBox(height: 10,),
        //               Row(
        //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                 crossAxisAlignment: CrossAxisAlignment.end,
        //                 children: [
        //                   Text("Rp 450.000",
        //                   style: GoogleFonts.poppins(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 20
        //                   ),
        //                   ),
        //                   GestureDetector(
        //                     onTap: () {
        //                       _setTicketDua();
        //                       Navigator.push(context, MaterialPageRoute(builder: (context) => Pembayaran(hargaterpilih: hargaterpilih, ticket_terpilih: ticket_terpilih, tingkat_terpilih: tingkat_terpilih)));
        //                     },
        //                     child: Container(
        //                       height: 40,
        //                       padding: EdgeInsets.symmetric(horizontal: 20),
        //                       decoration: BoxDecoration(
        //                         borderRadius: BorderRadius.circular(20),
        //                         color: Colors.blueAccent,                          
        //                         ),
        //                         child: Row(
        //                           children: [
        //                             Icon(Icons.shopping_bag_rounded, color: Colors.white,
        //                             ),
        //                             SizedBox(width: 5,),
        //                             Text("Beli", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),)
        //                           ],
        //                         ),
        //                     ),
        //                   )
        //                 ],
        //               )
        //             ],
        //           ),
        //       ),
        
        //       Container(
        //         height: 140,
        //         width: double.infinity,
        //         margin: EdgeInsets.symmetric(vertical: 12),
        //         padding: EdgeInsets.all(20),
        //         decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(20),
        //           color: Colors.white),
        //           child: Column(
        //             crossAxisAlignment: CrossAxisAlignment.start,
        //             children: [
        //               Text("Tiket untuk anak",
        //               style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 18),
        //               ),
        //               SizedBox(height: 5,),
        //               Text("Reguler", 
        //               style: GoogleFonts.poppins(color: Colors.grey,fontWeight: FontWeight.w500, fontSize: 12),),
        //               SizedBox(height: 10,),
        //               Row(
        //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                 crossAxisAlignment: CrossAxisAlignment.end,
        //                 children: [
        //                   Text("Rp 150.000",
        //                   style: GoogleFonts.poppins(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 20
        //                   ),
        //                   ),
        //                   GestureDetector(
        //                       onTap: () {
        //                       _setTicketTiga();
        //                       Navigator.push(context, MaterialPageRoute(builder: (context) => Pembayaran(hargaterpilih: hargaterpilih, ticket_terpilih: ticket_terpilih, tingkat_terpilih: tingkat_terpilih)));
        //                     },
        //                     child: Container(
        //                       height: 40,
        //                       padding: EdgeInsets.symmetric(horizontal: 20),
        //                       decoration: BoxDecoration(
        //                         borderRadius: BorderRadius.circular(20),
        //                         color: Colors.blueAccent,                          
        //                         ),
        //                         child: Row(
        //                           children: [
        //                             Icon(Icons.shopping_bag_rounded, color: Colors.white,
        //                             ),
        //                             SizedBox(width: 5,),
        //                             Text("Beli", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),)
        //                           ],
        //                         ),
        //                     ),
        //                   )
        //                 ],
        //               )
        //             ],
        //           ),
        //       ),
        
        //       Container(
        //         height: 140,
        //         width: double.infinity,
        //         margin: EdgeInsets.symmetric(vertical: 12),
        //         padding: EdgeInsets.all(20),
        //         decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(20),
        //           color: Colors.white),
        //           child: Column(
        //             crossAxisAlignment: CrossAxisAlignment.start,
        //             children: [
        //               Text("Tiket untuk anak",
        //               style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 18),
        //               ),
        //               SizedBox(height: 5,),
        //               Text("VIP", 
        //               style: GoogleFonts.poppins(color: Colors.grey,fontWeight: FontWeight.w500, fontSize: 12),),
        //               SizedBox(height: 10,),
        //               Row(
        //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                 crossAxisAlignment: CrossAxisAlignment.end,
        //                 children: [
        //                   Text("Rp 250.000",
        //                   style: GoogleFonts.poppins(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 20
        //                   ),
        //                   ),
        //                   GestureDetector(
        //                       onTap: () {
        //                       _setTicketEmpat();
        //                       Navigator.push(context, MaterialPageRoute(builder: (context) => Pembayaran(hargaterpilih: hargaterpilih, ticket_terpilih: ticket_terpilih, tingkat_terpilih: tingkat_terpilih)));
        //                     },
        //                     child: Container(
        //                       height: 40,
        //                       padding: EdgeInsets.symmetric(horizontal: 20),
        //                       decoration: BoxDecoration(
        //                         borderRadius: BorderRadius.circular(20),
        //                         color: Colors.blueAccent,                          
        //                         ),
        //                         child: Row(
        //                           children: [
        //                             Icon(Icons.shopping_bag_rounded, color: Colors.white,
        //                             ),
        //                             SizedBox(width: 5,),
        //                             Text("Beli", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),)
        //                           ],
        //                         ),
        //                     ),
        //                   )
        //                 ],
        //               )
        //             ],
        //           ),
        //       ),
            
        //     ],
        //   ),
        // ),
      ),
    );
  }
  }
