# lct-cooler

外付け水冷ユニット（BLE 名 `CoolingSystem LCT22002` / `LCT21001`）を Linux で動かすデーモン。
Mouse Computer G-Tune H6 で動作確認済み。

A daemon that keeps the external water cooling unit for Mouse Computer G-Tune running on Linux.

## インストール

```bash
sudo ./scripts/install.sh
```

| インストールされるもの | 内容 |
|---|---|
| ユーザー `lct-cooler` | 専用システムユーザー |
| `/usr/local/bin/lct-cooler` | 本体 |
| `/etc/lct-cooler.conf` | 設定（既存なら上書きしない） |
| `/etc/systemd/system/lct-cooler.service` | サービス |
| `/etc/dbus-1/system.d/lct-cooler.conf` | BlueZ へのアクセス許可 |

## 設定

`/etc/lct-cooler.conf` を編集し、`sudo systemctl reload lct-cooler` で反映。

| キー | 値 | 既定 |
|---|---|---|
| `address` | BLE アドレス。空なら名前で自動検出 | 空 |
| `fan` | ファン 0-100 %（0 で停止） | 50 |
| `pump` | ポンプ 0-100 %（0 で停止） | 60 |
| `pump_voltage` | 7 / 8 / 11 / 12 | 8 |
| `led` | on / off | on |
| `led_mode` | static / breathe / colorful / breathecolor | colorful |
| `led_color` | R,G,B | 0,255,255 |

## オン・オフ

```bash
sudo systemctl disable --now lct-cooler   # オフ
sudo systemctl enable --now lct-cooler    # オン
```

## アンインストール

```bash
sudo ./scripts/uninstall.sh           # 設定ファイルは残す
sudo ./scripts/uninstall.sh --purge   # 設定ファイルも削除
```

## License

GPL-3.0-or-later. The protocol is based on TUXEDO Control Center (GPL-3.0).
