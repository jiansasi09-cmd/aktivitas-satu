import 'package:flutter/material.dart';
import 'doctor_model.dart';

class DetailPage extends StatelessWidget {
  final Doctor doctor;

  const DetailPage({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                doctor.gambar,
                height: 250,
                width: 250,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              doctor.nama,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              doctor.spesialis,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Jadwal Praktik",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(doctor.jadwal),

            const SizedBox(height: 16),

            const Text(
              "Biografi Singkat",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(doctor.bio),

            const SizedBox(height: 16),

            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 5),
                Text(
                  doctor.rating.toString(),
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Konfirmasi"),
                        content: Text(
                          "Ingin membuat janji temu dengan ${doctor.nama}?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text("Tidak"),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Janji temu berhasil dibuat",
                                  ),
                                ),
                              );
                            },
                            child: const Text("Ya"),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Text("Buat Janji Temu"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}