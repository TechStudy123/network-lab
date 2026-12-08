# network-lab

ネットワーク入門の練習用のラボです。Codespaces の中で、PC・スイッチ・ルーター・サーバーの小さなネットワークを動かします。

- Codespaces で開く: 「Code」→「Codespaces」→「Create codespace on main」
- ターミナルで `lab start <題>`。終わったら `lab stop`

| 題 | 内容 |
|---|---|
| lan | PC 3台とスイッチ（MAC アドレス・スイッチの表） |
| address | アドレスを設定して届く範囲を確かめる |
| gateway | ゲートウェイが無いと届かない |
| arp | ARP と通信の流れ |
| routing | ルーターに経路を足す |
| trace | traceroute で経路をたどる |
| web | Web サーバーとの通信（層・TCP・HTTP と HTTPS） |
| dhcp | DHCP でアドレスをもらう |
| dns | DNS に問い合わせる |
| nat | 出口でアドレスが変わる（NAPT） |
| trouble-pc | 障害を直す：届かない PC |
| trouble-web | 障害を直す：名前で開けない Web |

コマンド: `lab start <題>`・`lab stop`・`lab list`・`lab in <機器> [sh]`（ルーターは設定の画面。sh を付けると Linux の画面）・`lab check`・`lab capture start <機器>`／`show`／`detail <番号>`（パケットの記録と表示。記録は captures/ に保存され、ダウンロードして Wireshark で開ける）
