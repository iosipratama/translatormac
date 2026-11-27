# Japanese style guide

This applies the app's English voice (calm, plain, a well-made Apple utility) to Japanese. Write each line as a Japanese Mac app would say it, not as a translation of the English.

## Voice
- Sentences (messages, notes, errors) use polite です・ます. Keep it calm and short, not stiff: no お客様, no 〜させていただきます.
- Buttons, menu items, tabs, column headers and list items use short noun or verb forms: 保存, コピー, 言語を管理…, 翻訳をコピー.
- Don't use ！. Instead of hype, state the fact plainly.
- Thanks are simple: 〜ありがとうございます. Pro is offered without pressure (今はしない, 無料プランで続ける).
- Errors say what happened and what to do: 〜できませんでした。〜してください。

## Typography
- No space between Japanese and Latin words or numbers: このMac, Apple Intelligenceを使って, 3件. Shortcut symbols stay as they are: ⌘⏎.
- Use full-width punctuation 、。？（）「」 inside Japanese text. Use a half-width colon for form labels (外観:), as macOS does.
- Use 「」 around UI names the user should find: 「設定」, 「購入を復元」. Write settings paths as 「システム設定」＞「一般」＞「言語と地域」.
- Keep "…" on commands that open more (言語を管理…), and on in-progress states (翻訳中…).
- Use ・ to join two phrases in a status line (3件の翻訳・このMacにのみ保存).
- Positional placeholders (%1$@, %2$@) when the word order changes.

## Glossary
| English | Japanese | Note |
|---|---|---|
| Translate (sidebar, menu) | 翻訳 | |
| Translate pane (as a place) | 翻訳画面 | "Open in Translate" → 翻訳画面で開く |
| Recent | 履歴 | The sidebar list of past translations |
| Saved | 保存済み | Save → 保存, Remove from Saved → 保存済みから削除 |
| History (setting) | 履歴 | |
| Original / Translation | 原文 / 翻訳 | |
| Detect Language / detected | 言語を検出 / 検出 | |
| Download / downloaded | ダウンロード / ダウンロード済み | "Not downloaded" → 未ダウンロード |
| on this Mac | このMac | Apple's own wording |
| needs internet once | 初回のみインターネット接続が必要 | |
| offline / without internet | オフライン / インターネットなしで | |
| Speak / read aloud | 読み上げる / 読み上げ | Stop speaking → 読み上げを停止 |
| Pronunciation | 発音 | |
| Fast / Best quality | 高速 / 高品質 | Translation quality |
| Speaking speed Slow / Fast | 遅い / 速い | Slider ends |
| Pro | Pro | Never translated |
| Free plan | 無料プラン | |
| free days | 無料期間 | |
| free translations (per day) | 無料翻訳 | 回 as the counter: 1日5回 |
| daily limit | 1日の上限 | |
| Lifetime / Yearly / Weekly | 買い切り / 年間プラン / 週間プラン | |
| Restore Purchases | 購入を復元 | Apple's standard wording |
| Manage Subscription… | サブスクリプションを管理… | |
| Cancel anytime | いつでも解約できます | |
| Not Now | 今はしない | |
| Try Again | やり直す | macOS's wording |
| Settings / System Settings | 設定 / システム設定 | |
| App (other apps) | App | Apple writes App, not アプリ, in system text |
| Apple Account | Apple Account | Apple Japanese keeps it in English (with a no-break space) |
| Window | ウインドウ | Apple's spelling |
| Website | ウェブサイト | macOS's wording |

## Checking
- Apple's own terms (Try Again, Not Now, setting names like 「リーダーと読み上げ」) are checked against macOS's own Japanese text on this Mac, not guessed.
- Every line has an English back-translation in the review CSV, so the meaning can be checked without reading Japanese.
- Look at it in the running app: Japanese is usually shorter than English, but look out for awkward line breaks in narrow places (sidebar card, plan rows, status bars).
