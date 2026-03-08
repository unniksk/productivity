# 💻 Unnik's Terminal Setup (2026 Edition)

A minimalist, high-performance Zsh configuration for macOS, optimized for speed, visual feedback, and professional development.

---

## 🏗 Architecture
This setup is split into two main files to maintain a clean `.zshrc`:
1.  **`~/.zshrc`**: Handles system paths, Oh My Zsh core, and plugin loading.
2.  **`~/.steeef-clean.zsh-theme`**: A modular theme file containing all visual logic.

---

## 🎨 The "Steeef-Clean" Theme
The theme is a custom-coded, single-line prompt designed to stay out of the way while providing critical info.

### 🔹 Visual Features
* **User-Centric:** Displays `%n` (User) and hides the redundant MacBook hostname.
* **Path Shrinking:** Uses `%3~` to show only the last 3 directories (e.g., `Documents/Project/src`).
* **Dynamic Error Alert:** The `$` prompt character turns **Red** if the previous command failed (non-zero exit code).
* **Python Awareness:** Displays the active `(venv)` name automatically.

### 🔹 Intelligent Git Integration
Displays the branch in **Turquoise** `(master)` with live status indicators:
* %F{28}●%f **Green**: Staged changes.
* %F{166}●%f **Orange**: Unstaged/Modified files.
* %F{161}●%f **Pink**: Untracked/New files.

---

## 🔌 Installed Plugins & Tools

| Tool | Command | Description |
| :--- | :--- | :--- |
| **fzf** | `CTRL+R` | **Fuzzy Finder**: Interactive, searchable command history. |
| **z** | `z [folder]` | **Frecency Jump**: Jump to common folders instantly without full paths. |
| **Auto-suggestions** | `Right-Arrow` | Predicts commands based on history with grey ghost text. |
| **Syntax Highlighting** | *Auto* | Valid commands turn **Green**; Typos turn **Red** before you hit Enter. |
| **Colored-Man** | `man [cmd]` | Adds color to manual pages for better readability. |

---

## ⌨️ Productivity Aliases

### File Safety
* `rm`, `cp`, `mv` are aliased to `-iv` (Interactive/Verbose). They will **ask for permission** before overwriting or deleting and report exactly what they did.

### Custom Functions
* `mkcd [folder]`: Creates a directory and `cd`s into it in one move.
* `peek [file]`: Opens the macOS **Quick Look** window for any file from the terminal.

### Configuration Shortcuts
* `zconf`: Edit `.zshrc` and source it immediately.
* `tconf`: Edit theme file and source it immediately.

### Global Pumping (Zsh Pipes)
* `[cmd] G`: Pipes to `grep`
* `[cmd] L`: Pipes to `less`
* `[cmd] NE`: Hides all error messages (`2>/dev/null`).

---

## 🚀 Re-Installation Guide (New Mac)

1. **Install Oh My Zsh**:
   `sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"`

2. **Install fzf via Brew**:
   `brew install fzf && $(brew --prefix fzf)/install`

3. **Clone Custom Plugins**:
   ```zsh
   git clone [https://github.com/zsh-users/zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
   git clone [https://github.com/zsh-users/zsh-syntax-highlighting.git](https://github.com/zsh-users/zsh-syntax-highlighting.git) ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting