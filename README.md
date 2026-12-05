# Vim Config for C and LaTeX

![Vim](https://img.shields.io/badge/Vim-%2311AB00.svg?style=for-the-badge&logo=vim&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)

A lightweight, distraction-free Vim configuration tailored for **C programming** and fast **LaTeX math typesetting** with custom UltiSnips. Designed to keep startup times fast while providing essential IDE-like ergonomics out of the box.

## Features

* **C Development Ready:** Configured with 4-space indentation, smart auto-indenting, automatic bracket/quote pairing, and enhanced syntax highlighting.
* **Fast LaTeX Workflow:** Full VimTeX integration paired with Zathura for instant PDF previews and custom `math` snippets triggered with `Tab`.
* **Clean Interface:** Styled with the Material color scheme, Lightline status bar, line numbers, and a transparent background that blends seamlessly with your terminal theme.

## Requirements

* **Vim** (8.0+ with `+python3` support for UltiSnips)
* **Git** & **curl** (for automated plugin installation)
* **Zathura** (PDF viewer configured for VimTeX)
* **GNU/Linux**

## Installation

```bash
git clone [https://github.com/miguelhahaa/vim.git](https://github.com/miguelhahaa/vim.git)
cd vim
chmod +x install.sh
./install.sh
