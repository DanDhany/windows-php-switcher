# 🚀 PHP Version Switcher for Windows

<div align="center">
  
![PHP Logo](https://www.php.net/images/logos/new-php-logo.svg)
  
# 🔄 PHP Version Switcher

**Seamlessly switch between PHP versions on Windows with just one command!**

[![Windows](https://img.shields.io/badge/Windows-0078D4?style=for-the-badge&logo=windows&logoColor=white)](https://www.microsoft.com/windows/)
[![PHP](https://img.shields.io/badge/PHP-777BB4?style=for-the-badge&logo=php&logoColor=white)](https://php.net)
[![Batch](https://img.shields.io/badge/Batch-4D4D4D?style=for-the-badge&logo=windows&logoColor=white)](https://docs.microsoft.com/en-us/windows-server/administration/windows-commands/windows-commands)

</div>

## 📋 Table of Contents

- [🌟 Features](#-features)
- [📸 Screenshots](#-screenshots)
- [🛠️ Installation](#️-installation)
- [⚙️ Configuration](#️-configuration)
- [🎯 Usage](#-usage)
- [🔧 How It Works](#-how-it-works)
- [📁 Directory Structure](#-directory-structure)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)

## 🌟 Features

<div align="center">
  
### ✨ What makes this special?

| Feature | Description |
|---------|-------------|
| 🎯 **One-Click Switching** | Switch PHP versions instantly with a simple menu |
| 🧹 **Clean PATH Management** | Automatically removes old PHP paths from system PATH |
| 🔍 **Auto-Detection** | Detects all PHP versions in your configured directory |
| ⚡ **Permanent Changes** | Updates system PATH permanently (no session-based changes) |
| 🖥️ **User-Friendly** | Beautiful CLI interface with clear instructions |
| 🛡️ **Safe & Reliable** | Validates all inputs and provides clear error messages |

</div>

## 📸 Screenshots

### 🎮 Main Interface
```
===========================================
  Pilih Versi PHP untuk Diaktifkan
===========================================

  1. php-8.2.0
  2. php-8.1.13
  3. php-8.0.26
  4. php-7.4.33
  5. php-7.3.33

  0. Batal

Masukkan nomor pilihan Anda [0-5]:
```

### ✅ Success Message
```
====================================================================
                          BERHASIL!
====================================================================

  Versi PHP aktif telah diubah menjadi:
  php-8.2.0

  PENTING:
  Harap BUKA JENDELA TERMINAL BARU (CMD/PowerShell/VSCode Terminal)
  agar perubahan ini dapat diterapkan.

====================================================================
```

## 🛠️ Installation

### 📥 Method 1: Quick Install (Recommended)

1. **Download** this repository
2. **Extract** to any folder (e.g., `D:\tools\php-switcher\`)
3. **Run** `ganti-php.bat` as Administrator

### 📥 Method 2: Manual Setup

1. **Clone or download** this repository
2. **Place** `ganti-php.bat` in a convenient location
3. **Configure** the PHP directory path (see [Configuration](#️-configuration))

## ⚙️ Configuration

### 🔧 Step 1: Set Your PHP Directory

**Open** `ganti-php.bat` in a text editor and modify this line:

```batch
set "PHP_PARENT_DIR=D:\laragon\bin\php"
```

**Change it to your PHP installation directory:**

```batch
set "PHP_PARENT_DIR=C:\path\to\your\php\versions"
```

### 📂 Step 2: Organize Your PHP Versions

Your directory structure should look like this:

```
📁 PHP_PARENT_DIR/
├── 📁 php-8.2.0/
│   ├── php.exe
│   └── ...
├── 📁 php-8.1.13/
│   ├── php.exe
│   └── ...
├── 📁 php-8.0.26/
│   ├── php.exe
│   └── ...
└── 📁 php-7.4.33/
    ├── php.exe
    └── ...
```

## 🎯 Usage

### 🚀 Quick Start

1. **Open** Command Prompt or PowerShell
2. **Navigate** to the directory containing `ganti-php.bat`
3. **Run** the command:
   ```batch
   ganti-php.bat
   ```
4. **Select** your desired PHP version from the menu
5. **Open a new terminal window** to use the new PHP version

### 🔄 Verify the Change

After switching, verify your PHP version:

```batch
php -v
```

**Expected output:**
```
PHP 8.2.0 (cli) (built: Dec  6 2022 15:31:23) (NTS Visual C++ 2019 x64)
Copyright (c) The PHP Group
Zend Engine v4.2.0, Copyright (c) Zend Technologies
```

## 🔧 How It Works

### 🧠 Technical Overview

```mermaid
graph TD
    A[Start Script] --> B[Clean PATH from old PHP entries]
    B --> C[Scan PHP directory for versions]
    C --> D[Display interactive menu]
    D --> E[User selects version]
    E --> F[Validate selection]
    F --> G[Update system PATH]
    G --> H[Display success message]
    H --> I[User opens new terminal]
```

### 🔍 Detailed Process

1. **PATH Cleaning**: The script reads your current user PATH from Windows Registry and removes any entries pointing to PHP directories
2. **Auto-Detection**: Scans your configured PHP directory for all available versions
3. **User Selection**: Presents a numbered menu with all detected PHP versions
4. **Validation**: Ensures the user input is valid and within range
5. **PATH Update**: Uses `setx` command to permanently update the user PATH
6. **Success Notification**: Provides clear instructions for the changes to take effect

## 📁 Directory Structure

```
php-switcher/
├── 📄 ganti-php.bat          # Main executable script
├── 📄 README.md              # This documentation
└── 📝 LICENSE               # MIT License
```

## 🤝 Contributing

We welcome contributions! Here's how you can help:

### 🐛 Reporting Issues

- **Bug reports**: Create an issue with detailed steps to reproduce
- **Feature requests**: Suggest new features or improvements
- **Documentation**: Help improve this README

### 🔧 Development

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### 🎯 Ideas for Contribution

- [ ] Add support for Linux/macOS (bash script)
- [ ] Create a GUI version
- [ ] Add PHP version detection (read from php.ini)
- [ ] Support for XAMPP/WAMP integration
- [ ] Add rollback functionality
- [ ] Create installer package

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

<div align="center">

### 🙏 Acknowledgments

- **PHP Community** for the amazing language
- **Windows Terminal Team** for the excellent CLI experience
- **All Contributors** who help improve this project

**Made with ❤️ for PHP developers**

</div>