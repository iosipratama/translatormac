#!/bin/zsh
# Captures the App Store screenshots from a Debug build in screenshot mode
# (see ScreenshotMode.swift): Pro unlocked, a sample trip in Recent and Saved,
# and the window at 1000×587.
#
# usage: Scripts/screenshots/capture.sh [dark|light] [output folder] [language]
#   dark  (default) writes 1-translate-without-internet.png, …
#   light           writes 1-translate-without-internet-light.png, …
#   language        en (default), or ja, zh-Hans, ko or de for the localized set: the app in that
#                   language and the five App Store screens in the Figma order,
#                   written to <output folder>/<language>/
#
# Build first with `bitrig build -destination generic/platform=macOS`.
# Needs French, German and Japanese downloaded in System Settings, and
# Accessibility and Screen Recording access for the app running this script.
# Your clipboard and system appearance are restored afterwards.
set -e

MODE=${1:-dark}
APP_LANG=${3:-en}
OUT=${2:-$HOME/Desktop/translate-screenshots}
[[ $MODE == light ]] && SUFFIX=-light || SUFFIX=
HERE=${0:A:h}
WORK=$(mktemp -d)
APP=${APP:-$(ls -td ~/Library/Bitrig/Users/*/Builds/*/DerivedData/Build/Products/Debug/"Translate Offline.app" 2>/dev/null | head -1)}
[[ -d $APP ]] || { echo "No Debug build found; run bitrig build first, or set APP=/path/to/Translate Offline.app"; exit 1 }
mkdir -p "$OUT"

echo "Compiling the window capture helper…"
swiftc -O "$HERE/WindowShot.swift" -o "$WORK/WindowShot" 2>/dev/null

CLIPBOARD=$(pbpaste)
SYSTEM_DARK=$(osascript -e 'tell application "System Events" to tell appearance preferences to get dark mode')
PID=
cleanup() {
    [[ -n $PID ]] && kill $PID 2>/dev/null
    printf '%s' "$CLIPBOARD" | pbcopy
    osascript -e "tell application \"System Events\" to tell appearance preferences to set dark mode to $SYSTEM_DARK"
    rm -rf "$WORK"
}
trap cleanup EXIT

# Everything below talks to the Debug build by process ID, never by name, so
# a copy installed in /Applications is never touched.
app() { osascript -e "tell application \"System Events\" to tell (first process whose unix id is $PID)" "$@" -e 'end tell' >/dev/null }
front() { osascript -e "tell application \"System Events\" to set frontmost of (first process whose unix id is $PID) to true"; sleep 0.6 }

# Starts a fresh copy (the text box has focus right after launch) at 1000×587.
# A third argument of NO hides pronunciation, for translations into the app's
# own language, whose readers don't need it spelled out.
launch() {
    [[ -n $PID ]] && { kill $PID 2>/dev/null; sleep 1.5 }
    "$APP/Contents/MacOS/Translate Offline" -screenshotMode YES -translationQuality fast -appearance $MODE \
        -sourceLanguage $1 -targetLanguage $2 -liveTranslate YES -showPronunciation ${3:-YES} \
        -AppleLanguages "($APP_LANG)" >/dev/null 2>&1 &
    PID=$!
    sleep 5
    front
    app -e 'set position of front window to {200, 120}' -e 'set size of front window to {1000, 587}'
}

# Pastes rather than types, so Caps Lock and keyboard layouts can't change the text.
translate() {
    front
    printf '%s' "$1" | pbcopy
    app -e 'keystroke "a" using command down' -e 'key code 51' -e 'keystroke "v" using command down' \
        -e 'delay 0.6' -e 'key code 36 using command down'
    sleep 9
}

shot() { front; "$WORK/WindowShot" $PID "$OUT/$1$SUFFIX.png" }

ROWS='outline 1 of scroll area 1 of group 2 of splitter group 1 of group 1 of front window'
select_row() { app -e "set selected of row $1 of $ROWS to true"; sleep 1.5 }

# The localized sets: the five screens of the App Store listing, in Figma's
# order, with sentences someone from that country would translate.
if [[ $APP_LANG != en ]]; then
    case $APP_LANG in
    ja)
        WIFI_PAIR=(ja en); WIFI="1204号室です。昨晩からWi-Fiがつながらないので、明日の朝のビデオ会議までに見ていただけますか？"
        LANGS_PAIR=(ja fr); LANGS="金曜日の夜7時に4名で予約したいです。静かな席はありますか？"
        PRIVATE_PAIR=(en ja); PRIVATE="Your appointment is confirmed for tomorrow at 10:00 a.m. Please bring your passport and insurance card to the front desk on the day."
        SAY_PAIR=(ja zh-Hans); SAY="甲殻類のアレルギーがあります。この料理にエビやカニは入っていますか？"
        SAVED_ROW=6    # the Paris terrace table; Korean readings are letter-by-letter, so not shown off
        RECENT_PAIR=(ja en); RECENT_ROW=9    # the Paris rail strike notice, French into Japanese, no reading
        ;;
    zh-Hans)
        WIFI_PAIR=(zh-Hans en); WIFI="我是1204房间的客人。Wi-Fi从昨晚开始就连不上，明早我有个视频会议，能在那之前帮我看一下吗？"
        LANGS_PAIR=(zh-Hans fr); LANGS="我想订周五晚上7点的四人桌，最好是安静一点的位置。"
        PRIVATE_PAIR=(ja zh-Hans); PRIVATE="お薬は1日3回、食後にお飲みください。眠くなることがありますので、車の運転はお控えください。"
        SAY_PAIR=(zh-Hans ja); SAY="我对甲壳类过敏。这道菜里有虾或者螃蟹吗？"
        SAVED_ROW=6    # the Paris terrace table
        RECENT_PAIR=(zh-Hans en); RECENT_ROW=9    # the Paris rail strike notice, French into Chinese, no reading
        ;;
    ko)
        WIFI_PAIR=(ko en); WIFI="1204호인데요, 어젯밤부터 와이파이가 안 돼요. 내일 아침에 화상 회의가 있어서 그 전에 좀 봐주실 수 있을까요?"
        LANGS_PAIR=(ko fr); LANGS="금요일 저녁 7시에 4인 테이블을 예약하고 싶은데, 조용한 자리가 있을까요?"
        PRIVATE_PAIR=(ja ko); PRIVATE="検査の結果は来週の火曜日にわかります。当日は保険証を忘れずにお持ちください。"
        SAY_PAIR=(ko ja); SAY="갑각류 알레르기가 있어요. 이 요리에 새우나 게가 들어가나요?"
        SAVED_ROW=6    # the Paris terrace table
        RECENT_PAIR=(ko en); RECENT_ROW=9    # the Paris rail strike notice, French into Korean, no reading
        ;;
    de)
        WIFI_PAIR=(de en); WIFI="Hallo, ich bin in Zimmer 1204. Das WLAN funktioniert seit gestern Abend nicht. Könnte sich das jemand vor meiner Videokonferenz morgen früh ansehen?"
        LANGS_PAIR=(de es); LANGS="Ich möchte für Freitagabend um 19 Uhr einen Tisch für vier Personen reservieren, am liebsten an einem ruhigen Platz."
        PRIVATE_PAIR=(es de); PRIVATE="Tome un comprimido cada ocho horas, después de comer. Puede dar sueño, así que no conduzca."
        SAY_PAIR=(de ja); SAY="Ich bin allergisch gegen Krebstiere. Sind in diesem Gericht Garnelen oder Krabben?"
        SAVED_ROW=6    # the Barcelona terrace table
        RECENT_PAIR=(de en); RECENT_ROW=9    # the Barcelona metro strike notice, Spanish into German, no reading
        ;;
    *) echo "No localized set for $APP_LANG yet"; exit 1 ;;
    esac
    OUT="$OUT/$APP_LANG"; mkdir -p "$OUT"

    echo "1/5 Translate without internet"
    launch $WIFI_PAIR; translate "$WIFI"; shot 1-translate-without-internet
    echo "2/5 Languages"
    launch $LANGS_PAIR; translate "$LANGS"; shot 2-languages
    echo "3/5 Nothing leaves your Mac"
    launch $PRIVATE_PAIR NO; translate "$PRIVATE"; shot 3-nothing-leaves-your-mac
    echo "4/5 Hear it, then say it"
    launch $SAY_PAIR; translate "$SAY"; shot 4-hear-it-then-say-it
    echo "5/5 Save the phrases you need"
    app -e 'keystroke "3" using command down'; sleep 2
    select_row $SAVED_ROW
    shot 5-save-the-phrases
    echo "Extra: Recent, for a history screen"
    launch $RECENT_PAIR NO
    app -e 'keystroke "2" using command down'; sleep 2
    select_row $RECENT_ROW
    shot 6-recent
    echo "Done: $OUT"
    exit 0
fi

echo "1/6 Translate without internet"
launch en ja
translate "Hi, I'm in room 1204 and the Wi-Fi hasn't worked since last night, so could someone please take a look before my video call tomorrow morning?"
shot 1-translate-without-internet

echo "2/6 Your words stay on your Mac"
launch ja en
translate "診察のご予約は明日午前10時で承りました。当日は保険証とお薬手帳をお持ちのうえ、受付までお越しください。"
shot 2-your-words-stay-on-your-mac

echo "3/6 Say it right"
launch en ja
translate "I have a severe shellfish allergy, so could you tell me whether this dish contains any shrimp or crab?"
shot 3-say-it-right

echo "4/6 Every translation, kept"
launch en ja
app -e 'keystroke "2" using command down'; sleep 2
select_row 9    # the German key-box message
shot 4-every-translation-kept

echo "5/6 Saved phrases"
app -e 'keystroke "3" using command down'; sleep 2
select_row 3    # the Kyoto taxi phrase, with pronunciation
shot 5-saved-phrases

echo "6/6 Made for Mac"
launch en de
translate "Could you recommend a quiet restaurant near the hotel where we could have a business dinner for four on Friday evening?"
shot 6-made-for-mac-no-menu
# Menu bar menus follow the system appearance, not the app's, so match it
# for this shot. The window sits right under the menu so it covers the sidebar.
osascript -e "tell application \"System Events\" to tell appearance preferences to set dark mode to $([[ $MODE == dark ]] && echo true || echo false)"
sleep 2
app -e 'set position of front window to {304, 31}'
front
app -e 'ignoring application responses' -e 'click menu bar item "Translation" of menu bar 1' -e 'end ignoring'
sleep 2
shot 6-made-for-mac
app -e 'key code 53'

echo "Done: $OUT"
