[![CI](https://github.com/mwf-yesido/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/mwf-yesido/myportofolio_mobile/actions/workflows/main.yaml)
# myportofolio_mobile

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

### Tugas 7

1. Widget tree adalah struktur dari sebuah aplikasi flutter dimana parent merupakan container yang diisi oleh child widget-nya
2. MyHomePage sebagai container utama yang memuat beberapa children berbentuk InfoCard dan ItemCard, InfoCard yang memuat satuan kartu sebuah text informasi, dan ItemCard yang memuat satuan cartu interaktif
3. MaterialApp adalah widget yang memiliki/membungkus beberapa widget yang biasa digunakan dalam aplikasi berbasis Material Design. MaterialApp biasa digunakan sebagai root widget dikarenakan ia dapat mengatur top-level navigasi dari aplikasi.
4. Stateless tidak akan berubah setelah dirender, sedangkan Statefull bisa memiliki perubahan saat state berubah (Content bisa dirubah).
5. BuildContext menyimpan objects yang bisa di-pass kepada method lain. Dalam method build(), BuildContext bisa digunakan untuk mendapatkan objek inherited misalnya dengan Theme.of(context).
6. Hot reload adalah aksi yang menyimpan perubahan kode dan meng-update/re-build widget tree, menyimpan state dari program. Hot restart akan menyimpan perubahan kode, kemudian memulai ulang aplikasi Flutter. Kita bisa menggunakan hot reload untuk memeriksa perubahan design dengan cepat. Namun, kita tidak bisa mengandalkannya saat ingin menguji perubahan state.

### Tugas 8
1. push() memasukkan route baru ke atas stack untuk ditampilkan tanpah mengubah route sebelumnya. pop() menghapus route paling atas dan menampilkan route di bawahnya. pushReplacement() mengganti route paling atas dengan route baru, menghilangkan route sebelumnya. Pilihan 'Home' di drawer akan menghapus route halaman saat ini (misalnya form), lalu menggantinya dengan halaman utama karena menggunakan pushReplacement(). Jika ada tombol yang melaksanakan pop(), halaman sebelumnya tidak akan muncul (assuming stack dibawah halaman utama bukan form).
2. Scaffold membuat layout basic Material Structure yang dapat memiliki child seperti AppBar, Drawer, body, dll. AppBar menyimpan tempat dengan fixed height untuk beberapa tombol action atau tampilan biasa seperti title. Drawer akan menunjukkan layar yang dapat dibuka dengan tombol untuk navigasi.
3. Karena ukuran terbatas, Form harus bisa memaksimalkan tempat yang diberikan. Padding memastikan ada jarak antara elemen dengan sisi-sisi app. Penggulir (ListView) dapat memaksimalkan layar dengan menampilkan pilihan dalam kotak kecil yang dapat di-scroll untuk dipilih.
4. GlobalKey digunakan untuk menjaga dan membuka akses kepada state yang diinginkan. validator dipakai untuk memvalidasi input untuk memastikan input tidak kosong. validate() akan menjalankan seluruh field yang memiliki validator. Pada tombol save, validator akan memeriksa apakah ada field yang kosong dan required di form yang memiliki key tersebut.

### Tugas 9
1. Karena aplikasi pertama kebanyakan menggunakan snake_case, sedangkan flutter meminta penggunaan camelCase. Ini membuat `flutter analyze` menghasilkan output tanpa 'error'
2. Agar flutter tidak mengirim ulang request HTTP setiap kali widget dibangun ulang
3. Token lebih bagus digunakan dalam aplikasi mobile karena aplikasi mobile tidak menggunakan cookie browser. Token juga bersifat stateless jadi server tidak menyimpan state setiap pengguna. Namun Session masih digunakan karena lebih praktis di web yang menggunakan cookie
4. very_good_workflows menjalankan build runner, dart format untuk memeriksa format dari kode, flutter analyze untuk memeriksa good practice, dan menjalankan pengujian seperti flutter test. berkas *.g.dart dimasukkan ke dalam .gitignore untuk mencegah duplikat karena akan dijalankan build runner yang membuat file tersebut.

AI overview: pada tugas dan tutorial ini, saya beberapa kali menggunakan AI untuk mencari informasi yang tidak diberikan dalam tutorial, seperti input Date untuk startedAt dan endedAt, dan juga untuk memperbaiki error saat menghandle CI/CD