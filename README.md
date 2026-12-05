# availability

[SuperSaaS](https://www.supersaas.com/) の無料 API から、予約の空き枠の開始と終了の日時を表示します。

## 使い方

`secret.rb` を作り、スケジュールの ID と管理者パスワードを書きます (gitignore しています)。

```ruby
SCHEDULE_ID = "..."
ADMIN_PASSWORD = "..."
```

```sh
% bundle install
% bundle exec ruby availability.rb
```

## テスト

```sh
% bundle exec rake test
```
