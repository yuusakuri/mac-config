# mac-config

macOS の設定ファイルを、別の Mac と共有するためのリポジトリです。

`home/` の中は、ホームディレクトリと同じ構成にしています。たとえば `home/.config/karabiner/` は `~/.config/karabiner/` に対応します。

## 含まれる設定

| パス | 内容 |
| --- | --- |
| `home/.config/karabiner/karabiner.json` | Karabiner-Elements のキー設定 |

## Karabiner-Elements の設定

内蔵キーボードなどでは、Windows の Control に近い指の使い方になるように、次のように変えています。

- CapsLock（A の左）を Command にします。
- 左 Command（スペースの左）を Control にし、単押しで英数にします。
- 右 Command、左右の Option、左 Control の単押しで、英数またはかなに切り替えます。
- Control + 数字で F1〜F12、Control + [ / ; ' で矢印キー、Control + K , L . で Home / End / PageUp / PageDown を送ります。

[yuusakuri/qmk_firmware](https://github.com/yuusakuri/qmk_firmware) の HHKB（ベンダー ID 18504、製品 ID 1）では、キーボード側の macOS 用レイヤー（`Fn + E`）で同じ配置にしています。そのため、CapsLock と、Command・Control・Option の単押しの設定は、HHKB に適用しません。

## 導入する

別の Mac で、次の手順を実行してください。

1. [Karabiner-Elements](https://karabiner-elements.pqrs.org/) を導入し、一度起動して権限を許可します。
2. このリポジトリは非公開のため、[GitHub CLI](https://cli.github.com/) で GitHub にログインしてから取得し、`install.sh` を実行します。

   ```bash
   gh repo clone yuusakuri/mac-config ~/work/mac-config
   ~/work/mac-config/install.sh
   ```

`install.sh` は `~/.config/karabiner` をこのリポジトリの `home/.config/karabiner` へのシンボリックリンクにします。Karabiner-Elements は設定を保存するときに karabiner.json を置き換えるため、ファイルではなくディレクトリをリンクしています。

すでに `~/.config/karabiner` がある場合は、`~/.config/karabiner.backup.<日時>` に移してからリンクします。

設定が反映されない場合は、Karabiner-Elements を再起動してください。

## 設定を変更する

Karabiner-Elements の画面で設定を変えると、このリポジトリの karabiner.json が書き換わります。変更をコミットして push し、別の Mac では `git pull` で取り込んでください。
