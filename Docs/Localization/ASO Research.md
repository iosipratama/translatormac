# App Store localization (ASO): Japanese, Korean, Chinese, German

Draft, 28 Nov 2026. Mac App Store. Research from ASOMobile (Keyword Check) for Japan, Korea, China, and Germany. Nothing here is live yet. English (US) fields stay as in `aso.md`.

## How to read the numbers

- **Pop** = Apple Search Ads popularity (5 to 100). 5 is the floor and often means "too small to measure", not zero.
- **Traffic** = ASOMobile's search volume estimate. Use it to compare words within one country, not across countries.
- ASOMobile only has iPhone search data. There's no Mac-only data, so treat these as a guide to which words people use, not Mac volumes.
- Every main word is crowded (about 250 apps per search). Top apps everywhere: Google Translate, Apple Translate, DeepL, Papago, and big "AI translator" apps. A new Mac app ranks faster on longer words like "offline translator" in the local language.

## Rules used

- Name 30, subtitle 30, keywords 100 characters. CJK characters count as 1 each.
- No word repeats across name, subtitle, and keywords. Keywords use commas with no spaces.
- No brand names (Papago, DeepL, Google, Youdao). They are popular (Papago 80 in Korea, DeepL 65 in Germany), but Apple rejects competitor names in keywords.
- Left out dictionary words (辞書, 사전, 词典, Wörterbuch) like in `aso.md`. They are popular but bring people looking for word definitions.
- Language names only from the app's 19 languages.
- Keep the brand "Translate Offline" at the start of the name in every country, then add the local word for "offline translator". Other offline translators on the Mac App Store do the same (Parlix - オフライン翻訳, Tolk – Offline-Übersetzer, iSeek 离线翻译器).

## Which listings each country reads

From ASOMobile's App Store Localization table:

| Country | Main listing | Also reads |
| --- | --- | --- |
| Japan | Japanese | English (US) |
| Korea | Korean | English (UK) |
| China | Chinese (Simplified) | English (UK) |
| Germany | German | English (UK) |
| USA | English (US) | Chinese (Simplified), Korean, and 7 more |

What this means:
- Japan also reads the English (US) keywords you already have, so the Japanese keywords don't need English words.
- The new Chinese (Simplified) and Korean listings also count in US search. A small extra.
- Later idea: an English (UK) listing would add 100 more keyword characters in Korea, China, and Germany (for example `translator`, which is Pop 61 in Germany).

---

## Japanese (Japan)

### Name (26/30)

```
Translate Offline: オフライン翻訳
```
"Translate Offline: Offline translation"

### Subtitle (22/30)

```
ネット不要の翻訳アプリ。英語・韓国語・中国語
```
"Translation app with no internet needed. English, Korean, Chinese"

Other options:
- B (19): `英語・韓国語・中国語をネットなしで翻訳` "Translate English, Korean, Chinese without internet"
- C (16): `Macの中だけで翻訳。ネット不要` "Translate only inside your Mac. No internet needed" (privacy first, fewer search words)

### Keywords (97/100)

```
通訳,英訳,和訳,文章,発音,読み上げ,翻訳機,ドイツ語,フランス語,スペイン語,イタリア語,ポルトガル語,ロシア語,アラビア語,タイ語,ベトナム語,トルコ語,ヒンディー語,インドネシア語,旅行
```

Only keep 発音 and 読み上げ if pronunciation and read aloud are in the listing's screenshots or description.

### Data (Japan)

| Word | Meaning | Pop | Traffic | Where used |
| --- | --- | --- | --- | --- |
| 翻訳 | translation | 78 | 5147 | Name |
| 英語 | English | 71 | 3934 | Subtitle |
| 韓国語 | Korean | 66 | 3067 | Subtitle |
| オフライン | offline | 61 | 2356 | Name (mostly offline games) |
| 中国語 | Chinese | 57 | 1954 | Subtitle |
| 英語翻訳 | English translation | 50 | 1698 | Name + subtitle |
| 韓国語翻訳 | Korean translation | 52 | 161 | Name + subtitle |
| 通訳 | interpreter | 49 | 21 | Keywords |
| フランス語 / スペイン語 | French / Spanish | 48 / 48 | 1311 / 1311 | Keywords |
| 翻訳アプリ | translation app | 46 | 1175 | Subtitle |
| ドイツ語 | German | 46 | 1094 | Keywords |
| 中国語翻訳 | Chinese translation | 45 | 1088 | Name + subtitle |
| タイ語 | Thai | 44 | 1005 | Keywords |
| translator | (English) | 41 | 777 | English (US) listing |
| 発音 / 読み上げ | pronunciation / read aloud | 39 / 39 | 709 / 797 | Keywords |
| オフライン翻訳 | offline translation | 33 | 411 | Name |
| 英訳 / 和訳 | into English / into Japanese | 31 / 5 | 173 / 495 | Keywords |
| 翻訳機 | translator (device) | 5 | 966 | Keywords |
| 辞書 | dictionary | 58 | 2141 | Left out |

---

## Korean (Korea)

### Name (27/30)

```
Translate Offline: 오프라인 번역기
```
"Translate Offline: Offline translator"

### Subtitle (20/30)

```
인터넷 없이 영어·일본어·중국어 번역
```
"English, Japanese, Chinese translation without internet"

Other option:
- B (18): `개인정보 걱정 없는 오프라인 번역` "Offline translation with no privacy worries" (privacy first, but repeats name words, so fewer search words)

### Keywords (96/100)

```
통역,여행,해외여행,외국어,발음,실시간,번역앱,스페인어,프랑스어,독일어,베트남어,태국어,러시아어,아랍어,이탈리아어,포르투갈어,튀르키예어,힌디어,인도네시아어,폴란드어,개인정보
```

### Data (Korea)

| Word | Meaning | Pop | Traffic | Where used |
| --- | --- | --- | --- | --- |
| 파파고 | Papago (brand) | 80 | 1403 | Not allowed |
| 번역기 | translator | 68 | 826 | Name |
| 여행 | travel | 65 | 684 | Keywords |
| 영어 / 일본어 | English / Japanese | 62 / 62 | 693 / 690 | Subtitle |
| 실시간 번역 | real-time translation | 57 | 33 | Keywords + subtitle |
| 중국어 | Chinese | 54 | 462 | Subtitle |
| 오프라인 | offline | 45 | 268 | Name (mostly offline games) |
| 스페인어 / 프랑스어 / 독일어 | Spanish / French / German | 43 / 39 / 38 | 134 / 102 / 96 | Keywords |
| 외국어 | foreign language | 37 | 223 | Keywords |
| 해외여행 | overseas travel | 36 | 194 | Keywords |
| 통역 | interpretation | 31 | 121 | Keywords |
| 발음 | pronunciation | 26 | 90 | Keywords |
| 개인정보 | personal data / privacy | 24 | 4 | Keywords |
| 번역 | translation | 5 | 568 | Subtitle |
| 번역앱 | translation app | 5 | 92 | Keywords |
| 오프라인 번역 | offline translation | 5 | 9 | Name |

Korean users search "번역기" (translator) much more than "번역" (translation). That's why the name uses 번역기.

---

## Chinese, Simplified (China)

### Name (24/30)

```
Translate Offline: 离线翻译器
```
"Translate Offline: Offline translator"

### Subtitle (15/30)

```
无需联网的英语、日语、韩语翻译
```
"English, Japanese, Korean translation, no internet needed"

Other option:
- B (17): `不联网也能翻译，文字只留在Mac上` "Translates without internet. Your text stays on your Mac" (privacy first, fewer search words)

### Keywords (91/100)

```
翻译软件,翻译官,中英,外语,出国,德语,俄语,法语,西班牙语,泰语,越南语,阿拉伯语,意大利语,葡萄牙语,土耳其语,印地语,印尼语,荷兰语,波兰语,乌克兰语,发音,朗读,隐私,文本
```

### Data (China)

| Word | Meaning | Pop | Traffic | Where used |
| --- | --- | --- | --- | --- |
| 英语 | English | 75 | 14158 | Subtitle |
| 翻译 | translation | 75 | 13922 | Name + subtitle |
| 日语 / 韩语 | Japanese / Korean | 56 / 56 | 2284 / 2299 | Subtitle |
| 德语 | German | 53 | 631 | Keywords |
| translate | (English) | 53 | 1686 | Name ("Translate") |
| 英语翻译 | English translation | 51 | 768 | Subtitle |
| 俄语 | Russian | 50 | 854 | Keywords |
| 法语 | French | 46 | 30 | Keywords |
| 韩语翻译 / 日语翻译 | Korean / Japanese translation | 45 / 43 | 627 / 661 | Subtitle |
| 翻译官 | translator (person) | 45 | 35 | Keywords |
| 翻译器 | translator (tool) | 44 | 1105 | Name |
| 西班牙语 / 泰语 | Spanish / Thai | 44 / 42 | 17 / 414 | Keywords |
| 离线翻译 | offline translation | 40 | 332 | Name |
| 外语 | foreign language | 40 | 441 | Keywords |
| 隐私 | privacy | 37 | 410 | Keywords |
| 出国翻译 | travel abroad translation | 36 | 189 | Keywords ("出国") |
| 翻译软件 | translation software | 29 | 4404 | Keywords |
| 发音 | pronunciation | 25 | 215 | Keywords |
| 词典 | dictionary | 59 | 3233 | Left out |
| 同声传译 / 语音翻译 / 拍照翻译 | live voice / voice / photo translation | 56 / 43 / 42 | | Left out (Mac app has no voice or camera) |

翻译软件 (translation software) has low Pop but high traffic, and "software" fits a Mac app. Worth keeping.

---

## German (Germany)

### Name (29/30)

```
Translate Offline: Übersetzer
```
"Translate Offline: Translator"

### Subtitle (29/30)

```
Text übersetzen ohne Internet
```
"Translate text without internet"

Other option:
- B (29): `Englisch & mehr ohne Internet` "English and more without internet"

### Keywords (99/100)

```
translator,englisch,spanisch,französisch,türkisch,arabisch,japanisch,dolmetscher,übersetzung,privat
```

German keywords have room for fewer words because German words are long. If you add an English (UK) listing later, move `translator` there and add `italienisch,russisch,polnisch,ukrainisch` here.

### Data (Germany)

| Word | Meaning | Pop | Traffic | Where used |
| --- | --- | --- | --- | --- |
| übersetzer | translator | 65 | 3004 | Name |
| deepl | brand | 65 | 3171 | Not allowed |
| translator | (English) | 61 | 2664 | Keywords |
| offline | offline | 56 | 1770 | Name (mostly games and music) |
| übersetzen | to translate | 45 | 773 | Subtitle |
| englisch | English | 42 | 458 | Keywords |
| sprachen | languages | 42 | 290 | Left out (language learning apps) |
| spanisch | Spanish | 39 | 287 | Keywords |
| translate | (English) | 39 | 723 | Name ("Translate") |
| ohne internet | without internet | 35 | 424 | Subtitle |
| übersetzung | translation | 32 | 66 | Keywords |
| dolmetscher | interpreter | 28 | 139 | Keywords |
| arabisch / türkisch / japanisch | Arabic / Turkish / Japanese | 27 / 27 / 27 | 120 / 18 / 2 | Keywords |
| datenschutz | data protection | 24 | 3 | Left out (used "privat") |
| offline übersetzer | offline translator | 5 | 0 | Name |

Use the umlaut: "übersetzer" has traffic, "ubersetzer" has almost none.

---

## Before publishing

- [ ] Ask a native speaker to read each name and subtitle once. The words come from real searches, but the phrasing is mine.
- [ ] Translate the description, promotional text, and What's New too. They don't affect search, but people read them.
- [ ] Use local screenshots if possible (translations into Japanese, Korean, Chinese, German).
- [ ] Decide if pronunciation and read aloud stay in the keywords for Japanese and Chinese (発音, 読み上げ, 发音, 朗读).
- [ ] Chinese (Traditional) for Taiwan and Hong Kong is a separate listing. Not covered here.
- [ ] Check rankings again about 4 weeks after the update.
