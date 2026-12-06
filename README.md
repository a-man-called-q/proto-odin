# Odin di Moonrepo

Workspace ini memasang compiler Odin lewat plugin TOML lokal untuk `proto`. Task `moon` memanggil `proto run odin` supaya versi compiler mengikuti `.prototools` dari root workspace.

## Mulai dari root workspace

Siapkan `proto` 0.64.1 atau lebih baru dan pastikan direktori shim `proto` ada di `PATH`. Versi yang dipin di workspace ini adalah Odin `2026-12` dan Moon `2.6.6`. [Panduan instalasi proto](https://moonrepo.dev/docs/proto/install)

```sh
proto trust .prototools
proto install odin
proto install moon
odin version
moon run hello:run
```

`proto trust` dijalankan sekali untuk mengaktifkan plugin dan pin versi lokal. `hello:run` mencetak `Halo dari Odin di Moonrepo!`.

| Perintah | Hasil |
| --- | --- |
| `moon run hello:check greeting:check` | Periksa tipe di aplikasi dan library. |
| `moon run greeting:test` | Jalankan tes package `greeting`. |
| `moon run hello:build` | Buat executable `apps/hello/hello` atau `apps/hello/hello.exe`. |

Moon mengenali proyek di `apps/*` dan `libs/*`. Aplikasi `hello` bergantung pada `greeting` dan mengimpornya melalui collection `libs`. Cache task build dan check memperhitungkan source library serta konfigurasi versi compiler.

## Plugin Odin

Plugin `plugins/odin.toml` memetakan versi `YYYY-MM` ke aset rilis resmi `dev-YYYY-MM`. Ubah `odin` di `.prototools` untuk mengganti versi, lalu jalankan `proto install odin` lagi. `proto versions odin` menampilkan tag bulanan tanpa sufiks. Ketersediaan arsip tergantung versi dan platform.

| Platform dengan aset resmi | Prasyarat untuk build dan test |
| --- | --- |
| macOS ARM64 | Xcode Command Line Tools |
| Linux x64 dan ARM64 | Clang |
| Windows x64 | MSVC dan Windows SDK |

Alur instalasi dan semua task Moon diuji di macOS ARM64. Lihat detail toolchain sistem dan aset yang tersedia di [dokumentasi Odin](https://odin-lang.org/docs/install/) dan [rilis resmi](https://github.com/odin-lang/Odin/releases).

Untuk memakai plugin langsung dari GitHub di repo lain, tambahkan konfigurasi berikut ke `.prototools` repo tersebut lalu jalankan `proto trust .prototools` dan `proto install odin`:

```toml
odin = "2026-12"

[plugins.tools]
odin = "https://raw.githubusercontent.com/a-man-called-q/proto-odin/main/plugins/odin.toml"
```

Atau salin `plugins/odin.toml` ke repo tersebut dan pakai path lokal:

```toml
odin = "2026-12"

[plugins.tools]
odin = "file://./plugins/odin.toml"
```
