## Jawaban Tugas Konseptual

### 1. Kubernetes: Pod dan Service
* **Pod** adalah unit terkecil yang dapat dibuat, dijadwalkan, dan dikelola di dalam Kubernetes. Satu Pod membungkus satu atau beberapa kontainer yang saling terkait serta berbagi jaringan (IP) dan penyimpanan (*storage*) yang sama.
* **Service** adalah lapisan abstraksi jaringan yang menyediakan alamat IP dan nama DNS tetap (*stable endpoint*) untuk mengakses sekumpulan Pod. Karena Pod bersifat sementara (*ephemeral*) dan IP-nya bisa berubah saat dibuat ulang, Service bertugas meneruskan dan menyeimbangkan trafik (*load balancing*) ke Pod yang sehat.

### 2. MLOps: Layanan AWS AI untuk Analisis Sentimen
Saya akan menggunakan **Amazon Comprehend** karena:
* **Terintegrasi penuh (*managed service*):** Merupakan layanan *Natural Language Processing* (NLP) dari AWS yang siap pakai untuk mendeteksi sentimen teks (positif, negatif, netral, atau campuran) tanpa perlu melatih dan mengelola model *machine learning* dari awal.
* **Mudah diintegrasikan dengan Python:** Dapat dipanggil langsung dari skrip `app.py` menggunakan AWS SDK (`boto3`) untuk menganalisis isi `data.txt` secara cepat dan efisien.
* **Skalabel dan hemat biaya:** Skema *pay-as-you-go* sesuai jumlah teks yang diproses sehingga cocok untuk kebutuhan aplikasi skala kecil hingga besar.

### 3. Observability: 2 Metrik Utama EC2
1. **CPU Utilization (`CPUUtilization`):** Memantau persentase penggunaan prosesor pada instance EC2 untuk memastikan aplikasi memiliki kapasitas komputasi yang cukup dan mendeteksi lonjakan beban (*bottleneck*) sejak dini.
2. **Memory Utilization (atau Disk Usage):** Memantau pemakaian RAM agar aplikasi tidak mengalami *Out of Memory* (OOM) *crash*, terutama pada instance berukuran kecil seperti `t2.micro`. *(Alternatif bawaan tanpa memasang CloudWatch Agent tambahan: **Status Check Failed** / `StatusCheckFailed` untuk memastikan kondisi sistem dan hardware instance tetap sehat.)*