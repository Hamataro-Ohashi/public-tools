# Zabbix Agent 設定手順（sedによるconf編集）

## 概要

viなどのエディタを使わず、`sed`で`zabbix_agentd.conf`を編集する手順です。

| 項目 | 内容 |
|---|---|
| 対象OS | Ubuntu 26 |
| 対象ソフト | Zabbix Agent 6.x系（`zabbix_agentd`） |
| 対象ファイル | `/etc/zabbix/zabbix_agentd.conf` |
| 前提 | sudo権限があること、confがインストール直後の状態であること |

> sedの動作は、対象confのコピーに対してGNU sed 4.9で確認済みです。手順4（systemdの設定）は実機では未確認です。

## 変更内容

行番号は編集前のものです。

| 行 | 編集前 | 編集後 |
|---|---|---|
| 117 | `Server=127.0.0.1` | コメントアウトし、下に`Server=xxx.xxx.xxx.xx1,xxx.xxx.xxx.xx2`を追加 |
| 171 | `ServerActive=127.0.0.1` | コメントアウトし、下に`ServerActive=xxx.xxx.xxx.xx1`を追加 |
| 182 | `Hostname=Zabbix server` | コメントアウトし、下に`Hostname=（サーバのホスト名）`を追加 |
| 304 | `# AllowRoot=0` | 元の行を残し、下に`AllowRoot=1`を追加 |
| 312 | `# User=zabbix` | 元の行と次のNOTE行を残し、その下に`User=root`を追加 |

## 1. 環境変数の設定

IPアドレスは実際の値に置き換えてください。以降の手順は同じシェルで実行します。

```bash
export CONF=/etc/zabbix/zabbix_agentd.conf
export ZBX_HOSTNAME=$(hostname)
export ZBX_SERVER='xxx.xxx.xxx.xx1,xxx.xxx.xxx.xx2'
export ZBX_ACTIVE='xxx.xxx.xxx.xx1'

# 値の確認
echo "$ZBX_HOSTNAME / $ZBX_SERVER / $ZBX_ACTIVE"
```

- `HOSTNAME`はbashが自動設定する変数のため、別名の`ZBX_HOSTNAME`を使用します。
- `ZBX_HOSTNAME`の値は、Zabbix Server側に登録した「ホスト名」と、大文字小文字も含めて一致させてください。

## 2. バックアップとsedの実行

### 2-1. バックアップ

```bash
sudo cp -p "$CONF" "${CONF}.org"
```

### 2-2. confの編集

**実行は1回だけにしてください。** 再実行すると`AllowRoot=1`と`User=root`が重複します。

```bash
sudo sed -i \
  -e "s|^Server=127\.0\.0\.1\$|#&\nServer=${ZBX_SERVER}|" \
  -e "s|^ServerActive=127\.0\.0\.1\$|#&\nServerActive=${ZBX_ACTIVE}|" \
  -e "s|^Hostname=Zabbix server\$|#&\nHostname=${ZBX_HOSTNAME}|" \
  -e "s|^# AllowRoot=0\$|&\nAllowRoot=1|" \
  -e "/^# User=zabbix\$/{n;s|\$|\nUser=root|}" \
  "$CONF"
```

| 記述 | 意味 |
|---|---|
| `^文字列\$` | 行全体が一致する行だけを対象にする（行番号のずれに影響されない） |
| `&` | 一致した元の行。`#&`で元の行をコメントアウトする |
| `\n` | 改行。元の行の下に新しい行を追加する |
| `n` | 次の行へ進む。`User=root`をNOTE行の下に入れるために使用 |
| `"..."` | シェルに変数を展開させるため、ダブルクォートで囲む |

### 2-3. やり直す場合

元に戻してから、2-2を再実行します。

```bash
sudo cp -p "${CONF}.org" "$CONF"
```

## 3. 編集結果の確認

```bash
sudo diff "${CONF}.org" "$CONF"
sudo grep -nE '^(Server|ServerActive|Hostname|AllowRoot|User)=' "$CONF"
```

`grep`の期待結果：

```
118:Server=xxx.xxx.xxx.xx1,xxx.xxx.xxx.xx2
173:ServerActive=xxx.xxx.xxx.xx1
185:Hostname=（ホスト名）
308:AllowRoot=1
318:User=root
```

## 4. systemd側の実行ユーザー変更

実行ユーザーはsystemdのサービス設定が優先されます。サービス側が`User=zabbix`の場合、confの編集だけではrootで起動しません。

### 4-1. 現在の設定を確認

```bash
systemctl show zabbix-agent -p User -p Group
```

### 4-2. 設定の上書き（`User=zabbix`と表示された場合）

```bash
sudo mkdir -p /etc/systemd/system/zabbix-agent.service.d
sudo tee /etc/systemd/system/zabbix-agent.service.d/override.conf >/dev/null <<'EOF'
[Service]
User=root
Group=root
EOF
sudo systemctl daemon-reload
```

## 5. 再起動と動作確認

```bash
sudo systemctl restart zabbix-agent
systemctl status zabbix-agent --no-pager
ps -eo user,cmd | grep '[z]abbix_agentd'
```

- `status`が`active (running)`であること
- `ps`の実行ユーザーが`root`であること

起動しない場合はログを確認します。

```bash
sudo journalctl -u zabbix-agent -n 50 --no-pager
sudo tail -n 50 /var/log/zabbix/zabbix_agentd.log
```

## 補足

- **`User=root`の効果:** この項目は`AllowRoot`が無効のときだけ使われるため、`AllowRoot=1`では実質的に効きません。残しても害はなく、rootで動くかどうかは`AllowRoot=1`と手順4で決まります。
- **セキュリティ:** root起動では、UserParameterなどのコマンドもrootで実行されます。特定のログやコマンドの権限だけが目的なら、zabbixユーザーのグループ追加やsudoersでの個別許可のほうが安全です。
- **Agent 2には流用不可:** Agent 2は設定ファイルが`zabbix_agent2.conf`で、`AllowRoot`と`User`の項目がありません。
