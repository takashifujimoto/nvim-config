## Start over
I used Packer to manage plugins.
Now I use Lazy.

rm config/lazy.lua
rm plugins/*

Neovim 本体系のディレクトリ削除（重要！）
エラー（Treesitterの破損や古いプラグインの残骸）を解消するには、ここを消すのが最も重要です。ターミナルで以下を実行してください。
bash
# プラグイン本体、LSPサーバー、パーサーの実体を削除
rm -rf ~/.local/share/nvim

# 状態記録（ファイルの履歴、SHADAなど）を削除
rm -rf ~/.local/state/nvim

# キャッシュ（コンパイル済みのLuaなど）を削除
rm -rf ~/.cache/nvim



