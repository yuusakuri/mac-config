# mac-config

macOS の設定ファイルを、別の Mac と共有するためのリポジトリです。

`home/` の中は、ホームディレクトリと同じ構成にしています。たとえば `home/.config/karabiner/` は `~/.config/karabiner/` に対応します。

## 含まれる設定

| パス | 内容 |
| --- | --- |
| `home/.config/karabiner/karabiner.json` | Karabiner-Elements のキー設定 |
| `home/Library/Application Support/Code/User/settings.json` | VS Code のユーザー設定 |
| `home/Library/Application Support/Code/User/keybindings.json` | VS Code のキーボードショートカット |
| `home/Library/Application Support/Code/User/snippets/` | VS Code のユーザースニペット |
| `home/.vscode/argv.json` | VS Code の起動設定と言語設定 |

## Karabiner-Elements の設定

内蔵キーボードなどでは、Windows の Control に近い指の使い方になるように、次のように変えています。

- CapsLock（A の左）を Command にします。
- 左 Command（スペースの左）を Control にし、単押しで英数にします。
- 右 Command、左右の Option、左 Control の単押しで、英数またはかなに切り替えます。
- Control + 数字で F1〜F12、Control + [ / ; ' で矢印キー、Control + K , L . で Home / End / PageUp / PageDown を送ります。

[yuusakuri/qmk_firmware](https://github.com/yuusakuri/qmk_firmware) の HHKB（ベンダー ID 18504、製品 ID 1）では、キーボード側の macOS 用レイヤー（`Fn + E`）で同じ配置にしています。そのため、CapsLock と、Command・Control・Option の単押しの設定は、HHKB に適用しません。

## 導入する

別の Mac に Karabiner-Elements と VS Code を導入してください。Karabiner-Elements は一度起動して、必要な権限を許可します。VS Code は終了してから設定を配置してください。

Bash を使用する場合は、次のコマンドを実行します。

```bash
mkdir -p ~/work
git clone https://github.com/yuusakuri/mac-config.git ~/work/mac-config
cd ~/work/mac-config
bash ./install.sh
```

Zsh を使用する場合は、次のコマンドを実行します。

```zsh
mkdir -p ~/work
git clone https://github.com/yuusakuri/mac-config.git ~/work/mac-config
cd ~/work/mac-config
zsh ./install.sh
```

`install.sh` は `~/.config/karabiner` をこのリポジトリの `home/.config/karabiner` へのシンボリックリンクにします。Karabiner-Elements は設定を保存するときに karabiner.json を置き換えるため、ファイルではなくディレクトリをリンクしています。

VS Code の設定、ショートカット、スニペット、起動設定は、それぞれの保存先へコピーします。VS Code の作業履歴や拡張機能の保存領域には触れません。コピー先に異なる内容のファイルがある場合は、`<元の名前>.backup.<日時>` に移します。Karabiner-Elements の設定ディレクトリも、既存のものがあれば同じ方法で保存します。

設定を反映するには、Karabiner-Elements と VS Code を起動し直してください。

## 設定を変更する

Karabiner-Elements の画面で設定を変えると、このリポジトリの karabiner.json が書き換わります。VS Code で設定を変えた場合は、変更したファイルを `home/` の対応する場所へコピーしてください。変更をコミットして push した後、別の Mac では `git pull` と `install.sh` を再実行して取り込みます。
