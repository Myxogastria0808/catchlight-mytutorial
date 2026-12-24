# catchlight-mytutorial

[Catchlight](https://github.com/hyperlogue/catchlight) のデスクトップエディタ [`@catchlight/editor`](https://www.npmjs.com/package/@catchlight/editor) の使い方メモ。

Catchlightは、1枚のイラストから2.5Dキャラクターアニメーションを作るツールキット。

> [!NOTE]
> このメモは `@catchlight/editor` 0.11.0 が対象。
> 本家のREADMEに出てくる `.clp` プロジェクトは0.13.0以降の機能なので、ここでは `.clm` モデルを使う。

## セットアップ

```bash
nix develop # direnvを使う場合は direnv allow
bun install
```

エディタが必要とする共有ライブラリ(Vulkan、Wayland、libxkbcommonなど)は `flake.nix` で `LD_LIBRARY_PATH` に設定している。

## エディタを起動する

```bash
bun run dev                # エディタを開く
bun run dev character.clm  # モデルを開く
```

`bun run dev` の中身は `bunx --bun catchlight-editor`。後ろに付けた引数はそのまま `catchlight-editor` に渡される。すでにエディタが起動している場合は、そのエディタでモデルが開く。

## 参考リンク

- [Catchlight(GitHub)](https://github.com/hyperlogue/catchlight)
- [日本語README](https://github.com/hyperlogue/catchlight/blob/main/README.ja.md)
- [ブラウザで試せるエディタのデモ](https://catchlight.hyperlogue.tech/?demo=editor)

