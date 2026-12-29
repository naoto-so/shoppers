# Shoppers

**A shopping assistance web application built with Ruby on Rails.**

**Ruby on Railsで開発した買い物代行Webアプリケーションです。**

---

## English

### Overview

Shoppers is a shopping assistance application that allows users to select products from a catalogue and submit orders containing multiple items.

This application was originally developed during my TechCamp programming training. In December 2026, I revisited the project, rebuilt its local development environment using Docker, and improved its functionality.

### Features

**User Features**
- User registration and login
- Browse available products
- Select multiple products for one order
- Preserve selected products when navigating between pages
- Submit orders with additional requests
- View order information

**Admin Features**
- Manage products
- View customer orders
- Prevent deletion of products associated with existing orders

### Development Highlights

- Rebuilt the local development environment using Docker Compose.
- Improved the order data structure using Active Record associations.
- Implemented a multi-item ordering workflow.
- Used `localStorage` to preserve product selections during navigation.
- Added restrictions to prevent deletion of products associated with existing orders.
- Managed changes using Git branches, commits, and GitHub Pull Requests.

### Technologies

- Ruby 2.6.5
- Ruby on Rails 6.0.5.1
- MySQL 5.7
- JavaScript
- HTML / CSS
- Docker / Docker Compose
- Git / GitHub

### Local Setup

**Prerequisites**
- Git
- Docker Desktop

**1. Clone the repository**

```bash
git clone https://github.com/naoto-so/shoppers.git
cd shoppers
```

**2. Configure environment variables**

```bash
cp .env.example .env
```

Edit `.env` and set your database password:

```env
DB_PASSWORD=your_password
```

**3. Build and start the containers**

```bash
docker compose up --build -d
```

**4. Set up the database**

```bash
docker compose exec web bundle exec rails db:create db:migrate db:seed
```

**5. Open the application**

Visit:

http://localhost:3000

### Stop the application

```bash
docker compose down
```

### Live Demo

Not currently deployed.

### Repository

https://github.com/naoto-so/shoppers

---

## 日本語

### アプリケーション概要

Shoppersは、商品一覧から複数の商品を選択し、まとめて注文できる買い物代行Webアプリケーションです。

TechCamp受講時に制作したアプリケーションをベースに、2026年12月にDockerを使用したローカル開発環境の再構築と機能の改修・改善を行いました。

### 主な機能

**ユーザー機能**
- ユーザー登録・ログイン
- 商品一覧の閲覧
- 複数商品の選択とまとめての注文
- ページ遷移時の商品選択状態の保持
- 追加リクエストを含む注文の送信
- 注文情報の確認

**管理者機能**
- 商品管理
- 注文情報の確認
- 注文に関連付けられた商品の削除制限

### 開発で取り組んだこと

- Docker Composeを使用したローカル開発環境の再構築
- Active Recordの関連付けを利用した注文データ構造の改善
- 複数商品をまとめて注文できる機能の実装
- `localStorage`を利用したページ遷移時の商品選択状態の保持
- 注文済み商品の削除を防止する制御の実装
- Gitのブランチ・コミット管理およびGitHub Pull Requestを利用した変更管理

### 使用技術

- Ruby 2.6.5
- Ruby on Rails 6.0.5.1
- MySQL 5.7
- JavaScript
- HTML / CSS
- Docker / Docker Compose
- Git / GitHub

### ローカル環境での起動方法

**事前準備**
- Git
- Docker Desktop

**1. リポジトリをクローン**

```bash
git clone https://github.com/naoto-so/shoppers.git
cd shoppers
```

**2. 環境変数を設定**

```bash
cp .env.example .env
```

`.env`を編集し、データベースのパスワードを設定してください。

```env
DB_PASSWORD=your_password
```

**3. コンテナをビルドして起動**

```bash
docker compose up --build -d
```

**4. データベースをセットアップ**

```bash
docker compose exec web bundle exec rails db:create db:migrate db:seed
```

**5. アプリケーションにアクセス**

ブラウザで以下を開いてください。

http://localhost:3000

### アプリケーションの停止

```bash
docker compose down
```

### 公開デモ

現在、公開環境へのデプロイは行っていません。

### GitHubリポジトリ

https://github.com/naoto-so/shoppers
