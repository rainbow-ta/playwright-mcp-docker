# Playwright + MCP Docker 環境

Docker コンテナ内で Playwright E2E テストと Playwright MCP サーバを動かすための最小構成です。

## 使い方（例）

- イメージをビルドする例  
  ```bash
  docker build -t my-playwright-env .
  ```  
  コンテナイメージを作成し、`my-playwright-env` という名前でローカルに保存します。

- Playwright E2E テストを実行する例  
  ```bash
  docker run --rm -it my-playwright-env npm run test:e2e
  ```  
  ビルド済みイメージからコンテナを起動し、`tests/e2e` 以下のテストを Playwright Test で実行します。終了後はコンテナを削除します。

- Playwright MCP サーバを起動する例  
  ```bash
  docker run --rm -it my-playwright-env npm run mcp:playwright
  ```  
  MCP サーバをインタラクティブに起動します。必要に応じてホスト側にポートを公開したい場合は `-p` オプションを付与してください。
