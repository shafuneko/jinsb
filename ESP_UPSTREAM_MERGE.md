# 上流 jinsb 2.2.1 (34306/jinsb main ef64bc1) の esp への取り込みレポート

## 概要

- fork: `shafuneko/jinsb`
- 取り込み元: `upstream/main` = `ef64bc1da0b5a7c4dfd2688b069d7d4484129487`（2.2.1、2.0 の `83559cc` から 22 commits）
- 取り込み先: `esp`（作業開始時点 `d4af6b5`、fork 独自 38 commits）
- マージコミット: `6259f3f339bad888db23af76f416d6c564c1eeeb`（parents: `d4af6b5` + `ef64bc1`、`--no-ff`）
- 後続コミット:
  - `cc23f32` tools: `make_app_engine.py` / `make_source.py` が Windows でも LF で生成するよう修正（生成物の改行ゆれ防止）
  - `9c19bbb` AppDelegate: Shortcuts テスト補助の `app_log` 宣言を追加（取り込み時に落とした upstream のローカル extern を復元）
  - `7407ede` Docs: 本レポートと `ESP.md` の追記
  - 最終コミット（本レポートの更新＋CI 生成の EspDemo assembly 同期、`[skip ci]`）: `jinsb/Tweaks/EspDemo/EspDemo_EspDemo.s` の 1 行のみ。CI run 53001689323 のビルドは同じ再生成済み assembly を使っているため、Release の IPA/SHA256 はこのコミットの内容と等価。
- `main` の fast-forward: `origin/main` を `83559cc` → `ef64bc1` に ff 更新済み（`git push origin upstream/main:main`、履歴書き換えなし）。

## 取り込んだ上流修正（2.0.1〜2.2.1）

- **2.2.1 (#99)**: SpringBoard のリストを1ターンでコピーして読む（`Bridge.m` の `list_pointers` / `walk_t`、`SelfTest.m` の競合テスト、バージョン 2.2.1）
- **2.2 (#93)**: iOS がキャッシュを消した後に kernelcache を再取得。レイアウトキャッシュを Documents に移動し、無ければ `krw_process_layout` 内でダウンロード（`Kernel.m` / `terminus/krw/krw_ext.m`）
- **2.2**: Shortcuts「Inject」アクション（`Shortcuts.swift` / `inject_in_background`）、起動時注入＋ホームに戻る設定（`JinsbSettingsViewController`）、Atria のウェルカム表示・天気アイコンのスイッチ
- **2.1〜2.1.2**: RealActionButton / ClipLog / Themes の新規 tweak、NetHUD 色修正、ClipLog のメインスレッド読み取り等の修正、アプリ内実行ログ
- **2.0.1〜2.0.6**: カーネルセッション後のモデルコピー削除（`KRWExtPurgeLoadedModels` / `purge_models`）、app injection の libs / 27.0 beta / A15 以降の共有キャッシュアドレス対応（`inj_there` / `inj_here`）、Atria 修正、注入ロック短縮（2.0.5）、バッテリー改善（2.0.6: 表示オフ中のタイマー休止 `jinsb_resting`、keep-alive 強化）、Clean up（古いモデル削除）ボタン
- **ef64bc1**: Apps タブで iOS 標準アプリ非対応の表示（`AppInject.m`、中国語ローカライズ）
- 付随: `make_fat.sh` のデバッグシンボル除去、`tweak_asm.py` の `_jinsb_timer_handler` 差し替え、`project.pbxproj` の uber バージョン 2.2.1 / Swift 設定、`Info.plist` の `UIFileSharingEnabled`

## 競合の解決（6ファイル）

1. **`jinsb/AppDelegate.m`**
   - fork の SIGTERM ハンドラ（`jinsb_engine_stop` / `rl_hooks_remove_all` / `app_log_flush`）と `[[JinsbMCP shared] startIfNeeded]` を維持。
   - upstream の Shortcuts テスト用起動引数 `shortcut` の `inject_in_background(...)` を追加（`app_log` の extern 宣言も明示）。
2. **`jinsb/Kernel.m`**
   - upstream の #93「先に `krw_process_layout` を呼ぶ」処理・`gKRWExtLogger`・新しいエラー文言を採用。
   - fork の `kernel_session_lock()` / footprint ログ / `[KS]` ログを維持。
   - **追加修正**: upstream が新設した #93 の早期 `return -1` 経路で `kernel_session_unlock()` を呼ぶようにし、ロック残り（次回注入のデッドロック）を防止。
   - 失敗時・終了時の upstream `purge_models()` と fork の footprint 付きログを両立。
3. **`jinsb/ViewController.m`**
   - fork の MCP ヘッダ（URL/トークン表示）/ **Stop KRW** ボタン / `jinsb_inject_now`（MCP `run_action inject` と共用）/ バッチログを維持。
   - upstream の `clean_old_models` / Settings（Inject on launch・Return to Home Screen）/ `kUnsettled` ガード / ゴミ箱ボタン / Shortcuts の `inject_in_background` / `injectThen:` / 完了通知 `_done` を統合。
   - `refresh` は両方の処理（MCP 表示・Stop KRW の状態・ログ末尾）を統合。`viewDidLayoutSubviews` は fork のヘッダ用レイアウトを維持。
   - 注入完了時は upstream の `idleTimerDisabled` 復元・60 秒後の `kUnsettled` 解除・Return to Home Screen を実行し、fork の `injected == -2`（別注入が進行中）のログ分岐も維持。
4. **`jinsb/AppEngine/AppEngine1.h` / `AppEngine2.h` / `AppEngine3.h`**（生成物）
   - `python3 tools/make_app_engine.py` で再生成（3 engines / 227 names）。
   - upstream 追加の `g_inj_latest` / `inj_here` / `inj_there` / `inj_delta` / `pump_own` と、fork 独自の `g_inj_fail` / `inj_fmt` / `inj_status` / `script_*` / `rl_plain_proxy` 等の両方を収録。LF で正規化。

## 自動マージされた重複ファイルの確認（13ファイル中の残り7つ）

- **`jinsb/Bridge.m`**: upstream #99（`list_pointers` で `copy` してから読む、`walk_t`/`walk_list`）と #66 の `inj_there`/`inj_here` を維持しつつ、fork の `rl_plain_proxy` / `twin_methods` 失敗ログ等を保持。
- **`jinsb/Inject.m`**: upstream の共有キャッシュ差分対応（`#66`）、signer の `__ulock_wait` 化、注入ロック短縮、`g_inj_latest` 期限チェックを採用。fork の `inj_status` / `g_inj_fail` はそのまま。
- **`jinsb/terminus/krw/krw_ext.m`**: upstream の Documents レイアウトキャッシュ＋kernelcache 再ダウンロードと、fork の socket carrier / physical aperture / PID hash 等を両立。`KRWHostVMInfo64Count` 互換も維持。
- **`jinsb/Prefs.m`**: upstream の Atria / RealActionButton / ClipLog / Themes 設定と fork の EspDemo 設定を両立。`prefs_keep_copy` の1回ガードも採用。
- **`jinsb/Script.m`**: upstream の `constant_function` の `inj_there` と `every()` タイマー休止（`jinsb_resting`）を採用しつつ、fork の mem.*/overlay.* バインディング・script_* 管理を保持。
- **`jinsb/Info.plist`**: fork の MCP 用ローカルネットワーク説明と upstream の `UIFileSharingEnabled` を両立。
- **`README.md`**: upstream の新 tweak 一覧と fork の MCP/ESP ドキュメントを両立。

## 生成物の再生成とホストテスト

- `python3 tools/make_app_engine.py`: 実行済み（差分は上記 AppEngine ヘッダのみ）。
- `python3 tools/make_source.py source --inline jinsb/default_source.json`: 実行済み、コミット済み内容と一致（差分なし）。
- `python3 tools/make_source.py source --only com.34306.knivesesp -o esp-repo`: 実行済み、`esp-repo/repo.json` / package と一致（差分なし）。
- `tools/add_tweak.sh` による OverlayHUD / EspDemo / ScriptCanvas の `.s` 再生成は macOS の Xcode ツールチェーンが必要なためローカルでは未実行。CI run 53001689323 がビルド前に同じ手順で再生成し、生成物は Release asset `generated-tweaks.tar.gz` に含まれる。ローカルで比較した結果:
  - `OverlayHUD_OverlayHUD.s` / `ScriptCanvas_ScriptCanvas.s` / `ScriptCanvas_ScriptCanvasHtml.s`: リポジトリと完全一致（SHA256 同一）。
  - `EspDemo_EspDemo.s`: 1 行のみ相異（上流 `tweak_asm.py` の `_dispatch_source_set_event_handler` → `_jinsb_timer_handler` 書き換え、2.0.6 バッテリー改善）。CI ビルドは書き換え後の assembly をコンパイルしているため、`.github/workflows/mcp-overlay.yml` の paths-ignore 対象でもあるこの生成物を CI artifact の内容に同期してコミットした（最終コミット）。これによりリポジトリの生成物は CI のビルド内容と一致する。
  - 上流が追加・変更した tweak の `.s`（ClipLog / RealActionButton / Themes / 2nd / Atria / NetHUD 等）は上流 main のコミット済み生成物をそのまま取り込んだ（上流の `tweak_asm.py` は既に同書き換えを含む）。
- `node tools/test_knivesesp.js`: **79 checks PASS / 0 FAIL**（`test_knivesesp_mem.js` のメモリチェーン fixture を含む。単体実行は export のみで出力なし・exit 0）。
- `git diff --exit-code -- jinsb/default_source.json esp-repo`: 一致。
- マージ後の競合マーカー残りなし（`git grep` 確認、Cylinder の Lua コメント区切りを除く）。

## CI・Release（結果）

- push 対象: `esp` = `9c19bbb`（コード）、`main` = `ef64bc1`（ff）。
- **CI run 53001689323**（`mcp-overlay-build`、push to `esp`）: **success**（全体 3m10s、`macos-26-intel` / Xcode SDK 26.5、BUILD SUCCEEDED）
  - URL: <https://github.com/shafuneko/jinsb/actions/runs/53001689323>
  - 全 step 成功: 生成（make_source / add_tweak 3 tweaks）、ホストテスト（生成物一致 + `node tools/test_knivesesp.js` 79 checks）、xcodebuild、IPA 梱包・fat 検査、シンボル検査、Release 更新。
  - fat 検査: `FAT CHECK OK: arm64e + arm64e.x1`（cpusubtypes `[2, 12]`、`lipo -archs`: `arm64e unknown(16777228,12)`）
  - シンボル検査: `SYMBOL CHECK OK`（2 slices、13 シンボル: `_overlay_hud_show/commit _esp_demo_handle/status _script_canvas_show/draw_json/orientation/status/reset _script_control_load/eval/status/stop`）
- **Release `mcp-overlay-latest` 更新済み**: <https://github.com/shafuneko/jinsb/releases/tag/mcp-overlay-latest>
  - ノートのビルド対象: `9c19bbbb5764bb16d506ff78e7699a7e46c48366`（`esp`）、bundle id `com.shafuneko.jinsb.mcp`、Xcode SDK 26.5。
  - `jinsb-mcp-overlay-unsigned.ipa`: **3,603,634 bytes**、SHA256 **`701f1e3843a1d5b4955f519cede5d02af2134612aac66fec868c634c2d9fe000`**
  - Release asset digest（GitHub API）も上記 SHA256 と一致。`jinsb-mcp-overlay-unsigned.ipa.sha256` の内容も一致。
  - `generated-tweaks.tar.gz`: 153,951 bytes（SHA256 `60fa425af994ac0df0238b494c24b9a4b726fc35e7e607d0a6bfd9cfda904357`）
  - 注: Release の target commitish 表示は初回作成時のもの（workflow は `gh release edit --notes` + `upload --clobber` のみで target を変更しない）。ビルド対象はノートと上記のとおり `9c19bbb`。
- このレポートと `ESP.md` の追記、および CI 生成 EspDemo assembly の同期は、CI 対象外（paths-ignore の docs / EspDemo `.s`）のみのコミットを `[skip ci]` で push し、上記のコード commit `9c19bbb` の CI/Release をそのまま最終値とする（IPA 非決定的のため再ビルドしない）。同期した EspDemo assembly は run 53001689323 が実際にコンパイルしたものと同一（Release の `generated-tweaks.tar.gz` より取得）。

## 注意点・未解決

- 実機での動作確認（Inject / respring 修正 / kernelcache 再取得 / Shortcuts / 新 tweak / ESP）は Breaker が行う。こちらでは実機 MCP は触っていない。
- 唯一の実ビルド手段は CI の macOS runner。Swift の Shortcuts 統合（AppIntents）は上流 2.2 でビルド実績があるが、fork の CI 構成（Xcode 26.6、Swift 5 モード）での初ビルドは CI 結果を参照。
- fork は `jinsb/Kernel.m` の `kernel_run` を `kernel_session_lock` で直列化しているため、上流 #93 の早期 return に unlock を追加した（上記）。他の upstream 変更で `kernel_run` に早期 return は追加されていない。
- `main` は ff のみ更新（force push なし）。`esp` 以外の既存ブランチは触っていない。
