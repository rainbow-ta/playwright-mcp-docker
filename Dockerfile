# Playwright公式のベースイメージを利用（必要に応じて最新版に変更してください）
FROM mcr.microsoft.com/playwright:v1.49.0-jammy

# 作業ディレクトリをリポジトリルートに設定
WORKDIR /app

# 依存関係解決用に package 定義のみコピー（レイヤキャッシュを有効活用）
COPY package*.json ./

# Node依存関係をインストール（ロックファイルがあれば npm ci に切り替え推奨）
RUN npm install

# 残りのソースコードをコピー（テストコードなどを含む）
COPY . .

# ブラウザバイナリと依存関係を明示的に整備（公式イメージでも再確認用に実行）
RUN npx playwright install --with-deps

# デフォルトはシェル起動（コンテナに入って手動でコマンド実行できるようにする）
CMD ["bash"]
