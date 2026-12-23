# dotfiles

**ConoHa VPS (Ubuntu)** と **Chromebook (Debian)** の間で、ターミナルやエディタの環境設定を統一するための個人用 dotfiles です。

## 含まれるファイル

| ファイル名 | 説明 |
| :--- | :--- |
| `.bashrc` | Gitブランチ（黄色）や GNU `screen` のセッション名（水色）を表示するカスタムプロンプト設定 |
| `.bash_aliases` | GNU `screen` 用の便利エイリアス（`sls`, `sr`, `sdr`, `sS`, `stree` など） |
| `.vimrc` | Vim の基本設定（スペース4つインデント、UTF-8文字コード、直感的な Undo / Redo など） |
| `install.sh` | ホームディレクトリ（`$HOME`）にシンボリックリンクを一括作成するセットアップスクリプト |

## 導入方法

ホームディレクトリにリポジトリをクローンし、`install.sh` を実行してください。

```bash
git clone git@github.com:garameki/dotfiles.git ~/dotfiles
chmod +x ~/dotfiles/install.sh
~/dotfiles/install.sh
source ~/.bashrc
```

*(※ `install.sh` は `ln -snfv` を使用しているため、既存の設定ファイルやリンクがあっても安全に `~/dotfiles` へのシンボリックリンクへ置き換えます)*

## 前提パッケージ

一部のエイリアスや機能を使うため、移行先の環境で以下をインストールしておくと快適に使えます。

* `screen`（セッション管理用）
* `psmisc`（`stree` エイリアスで使う `pstree` コマンド用）

```bash
sudo apt update && sudo apt install -y screen psmisc
```

