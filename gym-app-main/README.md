# gym-app

Flutter + Firebase Authentication（メールアドレス / パスワード）でログインするサンプルです。

## セットアップ

1. Flutter プロジェクトとして初期化していない場合は作成
   ```bash
   flutter create .
   ```
2. 依存関係を取得
   ```bash
   flutter pub get
   ```
3. Firebase プロジェクトを作成して Authentication の「メール / パスワード」を有効化
4. FlutterFire CLI で設定ファイルを生成
   ```bash
   flutterfire configure
   ```
5. 実行
   ```bash
   flutter run
   ```

## 実装内容

- `LoginScreen`
  - メールアドレスとパスワードを入力
  - `FirebaseAuth.instance.signInWithEmailAndPassword` でログイン
- `HomeScreen`
  - ログイン後に遷移
  - ログアウトボタンあり
- `AuthGate`
  - 認証状態を監視し、ログイン済みならホーム画面を表示
