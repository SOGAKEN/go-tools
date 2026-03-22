# go-tools

Go で書かれた CLI ツール集

## ツール一覧

### tree

ディレクトリツリーを表示するコマンド。

```bash
go run ./cmd/tree [directory]
go run ./cmd/tree -L 2 .  # 深さ制限
```

### json2csv

JSON ファイルを設定プロファイルに基づいて CSV に変換するツール。HTML パース対応。

```bash
go run ./cmd/json2csv -p <profile> <json-folder>
```

### screp

Google 検索結果をスクレイピングして CSV に出力するツール。

```bash
# keywords.csv にキーワードを配置して実行
go run ./cmd/screp
```

### provider

LLM API ゲートウェイサーバー。複数プロバイダー（AWS Bedrock / OpenAI / VertexAI Gemini）に対応し、結果を BigQuery に記録。

```bash
# .env と config.toml を設定後
go run ./cmd/provider

# マイグレーション
go run ./cmd/migrate
```

## ビルド

```bash
make build-all    # 全ツールをビルド
make build-tree   # 個別ビルド
```

## Docker (provider)

```bash
docker compose up
```

## 統合元リポジトリ

- Command-Line-Tools (tree)
- golang-tools (json2csv)
- GolangScrep (screp)
- Golang-provider (provider)
