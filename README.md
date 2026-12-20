# Arca Money Manager — Public Releases

Repositori distribusi binary publik untuk **Arca Money Manager** (aplikasi pengatur keuangan pribadi lintas platform berbasis **Tauri v2 + Rust + React**). Source code utama bersifat privat.

## Unduhan Terbaru

Buka halaman [Releases](https://github.com/fathanra-20/arca-releases/releases) untuk mengunduh versi terbaru:

- **Arch Linux / CachyOS**: Custom Pacman Repo `[arca]` (`paru -S arca-money-manager-bin` / `pacman -S arca-money-manager-bin`)
- **Linux (Debian / Ubuntu)**: `money-manager_*_amd64.deb`
- **Linux (Universal)**: `money-manager_*_amd64.AppImage`
- **Windows (x64)**: `money-manager_*_x64-setup.exe` / `money-manager_*_x64_en-US.msi`
- **Android (Universal ARM64 + ARMv7)**: `Arca-Money-Manager-*-android-universal.apk`
- **Web App**: https://mwaniku.vercel.app

## Instalasi di Arch Linux / CachyOS (Tanpa Perlu Akun AUR)

### 1. Setup & Install 1 Baris (Direkomendasikan)

```bash
curl -fsSL https://raw.githubusercontent.com/fathanra-20/arca-releases/main/install-arch.sh | bash
```

### 2. Setup Manual `/etc/pacman.conf` (mendukung `paru -Syu` / `pacman -Syu`)

Tambahkan blok berikut ke akhir `/etc/pacman.conf`:

```ini
[arca]
SigLevel = Optional TrustAll
Server = https://fathanra-20.github.io/arca-releases/$arch
```

Lalu pasang dan perbarui seperti paket biasa:

```bash
paru -Sy arca-money-manager-bin
# atau:
sudo pacman -Sy arca-money-manager-bin
```

### 3. Alternatif: Unduh `.pkg.tar.zst` atau build lewat `PKGBUILD`

```bash
curl -LO https://github.com/fathanra-20/arca-releases/releases/download/v0.1.0-alpha.2/arca-money-manager-bin-0.1.0alpha2-1-x86_64.pkg.tar.zst
paru -U ./arca-money-manager-bin-0.1.0alpha2-1-x86_64.pkg.tar.zst

# atau build dari PKGBUILD:
git clone https://github.com/fathanra-20/arca-releases.git
cd arca-releases/aur/arca-money-manager-bin
makepkg -si
```

## Lisensi

Didistribusikan di bawah lisensi [MIT](LICENSE).
