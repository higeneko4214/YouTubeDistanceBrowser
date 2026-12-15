# YouTube Distance Browser（iPad Air 2向け）

フロントカメラで顔の接近を検知し、近づきすぎたら画面を黒くして操作をブロックするアプリです。

## 必要なもの

- Windows PC
- GitHubアカウント（無料）
- Apple ID
- iPad Air 2 と USBケーブル
- Sideloadly（後述）

## 手順

### 1. GitHubにリポジトリを作る

1. https://github.com/new で新しいリポジトリを作成
   - Repository name: `YouTubeDistanceBrowser`（任意）
   - Public を選択（無料のGitHub Actionsを使うため）
   - 「Add a README file」にチェック
2. 作成したリポジトリに、このフォルダの中身をすべてアップロード
   - 方法A: GitHubの「Add file」→「Upload files」でドラッグ＆ドロップ
   - 方法B: Git for Windowsを使ってpush

必要なファイル一覧：
```
ContentView.swift
FaceDistanceDetector.swift
YouTubeDistanceBrowserApp.swift
Info.plist
project.yml
.github/workflows/build.yml
README.md
```

### 2. IPAをビルドする

1. リポジトリの「Actions」タブを開く
2. 「Build IPA」ワークフローを選択
3. 「Run workflow」をクリックして実行
4. 完了したら「Artifacts」から `YouTubeDistanceBrowser.ipa` をダウンロード

### 3. SideloadlyでiPadにインストール

1. https://sideloadly.io/ からSideloadlyをダウンロードしてインストール
2. Apple公式サイトからiTunesとiCloudの**デスクトップ版**をインストール  
   （Microsoft Store版は不可。Sideloadlyのサイトにリンクあり）
3. iPadをUSBケーブルで接続し、「このコンピュータを信頼」をタップ
4. Sideloadlyを起動し、ダウンロードしたIPAをドラッグ
5. Apple IDを入力して「Start」
6. iPad側で設定 → 一般 → VPNとデバイス管理 から開発者を信頼

### 注意

- 無料Apple IDの場合、**7日ごとに再インストール**が必要です
- カメラの使用許可を求められたら許可してください
- 感度は `FaceDistanceDetector.swift` の `closeThreshold` で調整できます

## ファイル構成

```
YouTubeDistanceBrowser/
├── ContentView.swift
├── FaceDistanceDetector.swift
├── YouTubeDistanceBrowserApp.swift
├── Info.plist
├── project.yml
├── README.md
└── .github/workflows/build.yml
```
