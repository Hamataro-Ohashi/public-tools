# public-tools

[日本語](#日本語) | [English](#english)

---

## 日本語

業務の効率化に使う、汎用の小さなツールをまとめたリポジトリです。
ツールの種類（HTML / BAT）ごとにディレクトリを分け、その下にツールごとのディレクトリを置いています。

---

### ツール一覧

#### HTML_tools（ブラウザで開いて使うツール）

| ツール | 概要 | ドキュメント |
|--------|------|--------------|
| [multi-url-opener](./HTML_tools/multi-url-opener/) | 複数のURLや検索語を、新しいタブでまとめて開きます | [README](./HTML_tools/multi-url-opener/README.md) |
| [multi_zip_downloader](./HTML_tools/multi_zip_downloader/) | 複数のURLのファイルを、タブを開かずに順番にダウンロードします。Web配布ファイルのダウンロード確認テストに使えます | [README](./HTML_tools/multi_zip_downloader/README.md) |

#### BAT_tools（Windowsのバッチファイル）

| ツール | 概要 | ドキュメント |
|--------|------|--------------|
| [clip-pw](./BAT_tools/clip-pw/) | よく使うIPアドレス・ユーザ名・パスワード・URLなどを、番号を選ぶだけでクリップボードにコピーします | [README](./BAT_tools/clip-pw/README.md) |

---

### ディレクトリ構成

```
public-tools/
├── README.md                              本書
├── LICENSE                                ライセンス（MIT License）
├── HTML_tools/
│   ├── multi-url-opener/
│   │   ├── README.md                      複数タブ開くツールの説明
│   │   └── multi-url-opener.html          複数タブ開くツール本体
│   └── multi_zip_downloader/
│       ├── README.md                      複数ZIPダウンロードツールの説明
│       └── multi-zip-downloader.html      複数ZIPダウンロードツール本体
└── BAT_tools/
    └── clip-pw/
        ├── README.md                      クリップボードコピーツールの説明
        └── clip-pw.bat                    クリップボードコピーツール本体
```

---

### 使い方

動作環境、事前準備、使い方、注意事項は、ツールごとに違います。
使う前に、各ディレクトリの **README.md** を確認してください。

---

### 共通の注意事項

- 入力したURLやデータは、ツールの外部（各Webサーバや検索エンジンなど）に送られる場合があります。機密情報の扱いに注意してください
- 本リポジトリのツールに含まれるIPアドレス・ユーザ名・パスワードなどは、すべてサンプル値です。実際の値を書き込んだファイルを、本リポジトリや共有フォルダに置かないでください

---

### ライセンス

本リポジトリのすべてのツールは [MIT License](./LICENSE) で公開しています。

- 個人・商用を問わず、無料で使用・改変・再配布できます
- 再配布する場合は、著作権表示とライセンス文（`LICENSE` ファイルの内容）を残してください
- 本ソフトウェアは無保証です。使用によって生じたいかなる損害についても、作者は責任を負いません

---
---

## English

> **Note:** This README is the only document in this repository provided in English.
> All other documents — including the README of each tool, the comments in the source code, and the messages shown by the tools — are written in Japanese in principle.
> Please use a translation tool if necessary.

A collection of small, general-purpose tools for improving work efficiency.
The tools are grouped by type (HTML / BAT), and each tool has its own directory under its group.

---

### Tool List

#### HTML_tools (tools that run in a web browser)

| Tool | Description | Documentation (Japanese) |
|------|-------------|--------------------------|
| [multi-url-opener](./HTML_tools/multi-url-opener/) | Opens multiple URLs or search terms at once, each in a new tab | [README](./HTML_tools/multi-url-opener/README.md) |
| [multi_zip_downloader](./HTML_tools/multi_zip_downloader/) | Downloads files from multiple URLs one after another without opening tabs. Useful for testing downloads of files distributed over the web | [README](./HTML_tools/multi_zip_downloader/README.md) |

#### BAT_tools (Windows batch files)

| Tool | Description | Documentation (Japanese) |
|------|-------------|--------------------------|
| [clip-pw](./BAT_tools/clip-pw/) | Copies frequently used values such as IP addresses, user names, passwords and URLs to the clipboard just by choosing a number | [README](./BAT_tools/clip-pw/README.md) |

---

### Directory Structure

```
public-tools/
├── README.md                              This document
├── LICENSE                                License (MIT License)
├── HTML_tools/
│   ├── multi-url-opener/
│   │   ├── README.md                      Description of the multi-tab opener
│   │   └── multi-url-opener.html          Multi-tab opener
│   └── multi_zip_downloader/
│       ├── README.md                      Description of the multi-ZIP downloader
│       └── multi-zip-downloader.html      Multi-ZIP downloader
└── BAT_tools/
    └── clip-pw/
        ├── README.md                      Description of the clipboard copy tool
        └── clip-pw.bat                    Clipboard copy tool
```

---

### Usage

Requirements, preparation, usage and notes differ for each tool.
Please read the **README.md** in each tool's directory (written in Japanese) before use.

---

### General Notes

- URLs and data you enter may be sent outside the tool (for example, to web servers or search engines). Be careful when handling confidential information.
- All IP addresses, user names, passwords and similar values included in the tools in this repository are sample values. Do not put files containing real values in this repository or in shared folders.

---

### License

All tools in this repository are released under the [MIT License](./LICENSE).

- You may use, modify and redistribute them free of charge, for both personal and commercial purposes.
- When redistributing, please keep the copyright notice and the license text (the contents of the `LICENSE` file).
- This software is provided without warranty. The author is not liable for any damages arising from its use.
