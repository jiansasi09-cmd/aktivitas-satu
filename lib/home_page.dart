import 'package:flutter/material.dart';
import 'doctor_model.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Doctor> doctors = [
      Doctor(
        nama: "dr. Ahmad Hidayat",
        spesialis: "Dokter Umum",
        jadwal: "Senin - Jumat (08.00 - 17.00)",
        bio: "Dokter umum berpengalaman lebih dari 10 tahun.",
        rating: 4.8,
        gambar:
            "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d",
      ),

      Doctor(
        nama: "dr. Sinta",
        spesialis: "Dokter Gigi",
        jadwal: "Senin - Sabtu (09.00 - 15.00)",
        bio: "Dokter gigi spesialis perawatan gigi.",
        rating: 4.7,
        gambar:
            "https://images.unsplash.com/photo-1559839734-2b71ea197ec2",
      ),

      Doctor(
        nama: "dr. Andi",
        spesialis: "Dokter Anak",
        jadwal: "Senin - Jumat (10.00 - 18.00)",
        bio: "Dokter anak ramah dan profesional.",
        rating: 4.9,
        gambar:
            "https://images.unsplash.com/photo-1537368910025-700350fe46c7",
      ),

      Doctor(
        nama: "dr. Budi",
        spesialis: "Dokter Hewan",
        jadwal: "Setiap Hari (08.00 - 20.00)",
        bio: "Dokter hewan spesialis kucing dan anjing.",
        rating: 4.6,
        gambar:
            "https://images.unsplash.com/photo-1517841905240-472988babdf9",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pilih Dokter"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // GAMBAR
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),

                child: Image.network(
                  "https://images.unsplash.com/photo-1582750433449-648ed127bb54",
                  height: 250,
                  width: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // LIST DOKTER
            Expanded(
              child: ListView.builder(
                itemCount: doctors.length,

                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(18),
                      ),

                      onPressed: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                                DetailPage(doctor: doctors[index]),
                          ),
                        );
                      },

                      child: Text(
                        doctors[index].spesialis,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}