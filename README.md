# RIHLA — The Arabic Adventure
Prototipe website statis tanpa dependensi. Buka index.html di browser atau jalankan `python -m http.server 8000`.

## GitHub dan Vercel
1. Ekstrak ZIP. Buat repository GitHub baru.
2. Upload semua file di dalam folder (index.html harus berada di root repository).
3. Di Vercel pilih Add New Project, import repository.
4. Framework Preset: Other. Build Command kosong, Output Directory default/root. Deploy.

## Fitur dan batasan
Pilihan kelas 1–12, peta level, kuis dua arah dan listening, XP, bintang, nyawa, boss challenge, kamus dan profil. Progres disimpan di localStorage per browser; bukan akun cloud. Materi contoh 35 entri dibagi dalam 7 unit, digunakan bersama dalam jenjang dengan jumlah unit berbeda; belum merupakan kurikulum lengkap per kelas. Audio memakai speechSynthesis dan memerlukan suara Arab yang didukung perangkat. Belum ada login, dashboard guru, penilaian pelafalan atau database. Tidak memerlukan API key. Tambahkan materi di array units dalam app.js. Desain menggunakan CSS dan emoji, tanpa aset eksternal.
