# 📦 autoCompressed.sh

✨ *An automated 7-Zip compression and recursive extraction Bash script* ✨

---

## 📝 Description

**autoCompressed.sh** is a Bash script designed to simplify working with `.7z` compressed files. It allows you to:

* 📦 Compress files using **7-Zip**
* 📂 List the contents of compressed files
* 🔁 Recursively extract nested `.7z` archives
* 🎨 Display clean, colored terminal output

This script is especially useful for **CTFs**, **automation**, and **learning Bash scripting**.

---

## ⚙️ Requirements

Before using this script, make sure you have:

* 🐧 Linux or macOS (or WSL)
* 🛠️ `7z` (p7zip) installed

### Install 7-Zip

**Debian / Ubuntu**

```bash
sudo apt install p7zip-full
```

**Arch Linux**

```bash
sudo pacman -S p7zip
```

**macOS (Homebrew)**

```bash
brew install p7zip
```

---

## 🚀 Usage

```bash
./autoCompressed.sh [option] <file> [compressed_file]
```

### 🔹 Options

| Option | Description                      |
| ------ | -------------------------------- |
| `-c`   | 📦 Compress a file               |
| `-d`   | 🔁 Decompress (recursive)        |
| `-l`   | 📂 List compressed file contents |
| `-h`   | ❓ Show help panel                |

---

## 📌 Examples

### 📦 Compress a file

```bash
./autoCompressed.sh -c file.txt file.7z
```

### 🔁 Decompress recursively

```bash
./autoCompressed.sh -d file.7z
```

### 📂 List contents

```bash
./autoCompressed.sh -l file.7z
```

---

## 🎨 Features

* Colored output for better readability
* Recursive extraction of nested archives
* Signal handling (`Ctrl+C`)
* Silent execution (clean terminal)

---

## ⚠️ Disclaimer

This script is intended for **educational and authorized use only**. The author is not responsible for misuse.

---

👨‍💻 *Made with Bash & 7-Zip*

