# Arca Money Manager — Public Releases

Repositori distribusi binary publik untuk **Arca Money Manager** (aplikasi pengatur keuangan pribadi lintas platform berbasis **Tauri v2 + Rust + React**). Source code utama bersifat privat.

## Unduhan Terbaru

Buka halaman [Releases](https://github.com/fathanra-20/arca-releases/releases) untuk mengunduh versi terbaru:

- **Arch Linux / CachyOS**: `arca-money-manager-bin-*-x86_64.pkg.tar.zst` (dan `aur/arca-money-manager-bin/PKGBUILD`)
- **Linux (Debian / Ubuntu)**: `money-manager_*_amd64.deb`
- **Linux (Universal)**: `money-manager_*_amd64.AppImage`
- **Windows (x64)**: `money-manager_*_x64-setup.exe` / `money-manager_*_x64_en-US.msi`
- **Android (Universal ARM64 + ARMv7)**: `Arca-Money-Manager-*-android-universal.apk`
- **Web App**: https://mwaniku.vercel.app

## Instalasi di Arch Linux / CachyOS

### 1. Langsung via `paru` atau `pacman` (paket `.pkg.tar.zst`)

```bash
curl -LO https://github.com/fathanra-20/arca-releases/releases/download/v0.1.0-alpha.1/arca-money-manager-bin-0.1.0alpha1-1-x86_64.pkg.tar.zst
paru -U ./arca-money-manager-bin-0.1.0alpha1-1-x86_64.pkg.tar.zst
# atau:
sudo pacman -U ./arca-money-manager-bin-0.1.0alpha1-1-x86_64.pkg.tar.zst
```

### 2. Build via `PKGBUILD` lokal

```bash
git clone https://github.com/fathanra-20/arca-releases.git
cd arca-releases/aur/arca-money-manager-bin
makepkg -si
```

### 3. Via AUR (`paru -S arca-money-manager-bin`)

Setelah maintainer mendorong paket `aur/arca-money-manager-bin` ke AUR, pengguna dapat memasang & memperbarui langsung dengan:

```bash
paru -S arca-money-manager-bin
```

## Lisensi

Didistribusikan di bawah lisensi [MIT](LICENSE).
