//
//  ScreenshotMode.swift
//  TranslatorMac
//

import Foundation
import SwiftData

/// A Debug-only setup for App Store screenshots: launch with
/// `-screenshotMode YES` to unlock Pro, let the window shrink to 1000×587,
/// and fill Recent and Saved with a sample trip kept in memory, so the real
/// history is never touched. Release builds ignore the flag entirely.
///
/// `Scripts/screenshots/capture.sh` drives the whole capture.
enum ScreenshotMode {
    static var isEnabled: Bool {
        #if DEBUG
        UserDefaults.standard.bool(forKey: "screenshotMode")
        #else
        false
        #endif
    }

    /// An in-memory history filled with the sample trip, or `nil` when
    /// screenshot mode is off.
    @MainActor
    static func sampleContainer() throws -> ModelContainer? {
        #if DEBUG
        guard isEnabled else { return nil }
        let container = try ModelContainer(
            for: TranslationHistory.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        for sample in sampleTrip(forAppLanguage: Bundle.main.preferredLocalizations.first) {
            let entry = TranslationHistory(
                sourceText: sample.text,
                translatedText: sample.translation,
                sourceLanguage: sample.source,
                targetLanguage: sample.target,
                createdAt: .now.addingTimeInterval(-sample.hoursAgo * 3600)
            )
            if sample.isSaved {
                entry.isSaved = true
                entry.savedAt = entry.createdAt
            }
            container.mainContext.insert(entry)
        }
        return container
        #else
        return nil
        #endif
    }

    #if DEBUG
    private struct Sample {
        var source: String
        var target: String
        var text: String
        var translation: String
        /// Relative to launch, so "12 min ago" and "yesterday" stay true.
        var hoursAgo: Double
        var isSaved = false
    }

    /// The trip that fits the language the app is showing, so localized App
    /// Store screenshots show someone from that country travelling.
    private static func sampleTrip(forAppLanguage language: String?) -> [Sample] {
        switch language {
        case "ja": japaneseTrip
        case "zh-Hans": chineseTrip
        case "ko": koreanTrip
        case "de": germanTrip
        default: sampleTrip
        }
    }

    /// A Japanese traveller's week, newest first: Seoul today, a work trip
    /// and Paris before it. Translations come from Apple's on-device models.
    private static let japaneseTrip: [Sample] = [
        Sample(source: "ja", target: "ko",
               text: "チェックアウトの後、夕方まで荷物を預かってもらえますか？空港行きのバスは午後5時に出ます。",
               translation: "체크아웃 후에 저녁까지 짐을 맡겨주실 수 있나요? 공항 가는 버스는 오후 5시에 출발합니다.",
               hoursAgo: 0.2, isSaved: true),
        Sample(source: "ko", target: "ja",
               text: "조식은 2층 레스토랑에서 오전 7시부터 10시까지 제공됩니다.",
               translation: "朝食は2階レストランで午前7時から10時まで提供されます。",
               hoursAgo: 1.4),
        Sample(source: "ja", target: "ko",
               text: "辛さ控えめでお願いできますか？",
               translation: "매운맛을 줄여서 부탁드릴 수 있나요?",
               hoursAgo: 3, isSaved: true),
        Sample(source: "ja", target: "ko",
               text: "明洞駅の6番出口までお願いします。",
               translation: "명동역 6번 출구까지 부탁드립니다.",
               hoursAgo: 5, isSaved: true),
        Sample(source: "ko", target: "ja",
               text: "지하철 2호선은 공사로 인해 오늘 밤 11시까지만 운행합니다.",
               translation: "地下鉄2号線は工事のため今夜11時まで運行します。",
               hoursAgo: 20),
        Sample(source: "ja", target: "ko",
               text: "甲殻類のアレルギーがあります。この料理にエビやカニは入っていますか？",
               translation: "갑각류 알레르기가 있습니다. 이 요리에 게나 새우가 들어있나요?",
               hoursAgo: 26, isSaved: true),
        Sample(source: "ja", target: "en",
               text: "部屋のWi-Fiが昨晩からつながりません。見ていただけますか？",
               translation: "The Wi-Fi in the room hasn't been connected since last night. Could you please check it?",
               hoursAgo: 49, isSaved: true),
        Sample(source: "en", target: "ja",
               text: "Your package will be delivered between 2 and 5 p.m. Please make sure someone is available to sign for it.",
               translation: "あなたの荷物は午後2時から5時の間に配達されます。署名できる人がいることを確認してください。",
               hoursAgo: 53),
        Sample(source: "fr", target: "ja",
               text: "En raison d'une grève, le trafic sera fortement perturbé sur la ligne RER B ce jeudi.",
               translation: "ストライキのため、今週木曜日にRER B線の交通は大幅に混乱します。",
               hoursAgo: 98),
        Sample(source: "ja", target: "fr",
               text: "今夜8時に2人でテラス席は空いていますか？",
               translation: "Y a-t-il des places en terrasse disponibles pour nous deux à 20 heures ce soir ?",
               hoursAgo: 100, isSaved: true),
        Sample(source: "fr", target: "ja",
               text: "Le musée est fermé le mardi. Les billets réservés en ligne sont valables toute la journée.",
               translation: "博物館は火曜日に休館です。オンラインで予約したチケットは一日中有効です。",
               hoursAgo: 122),
    ]

    /// A traveller from mainland China, newest first: Tokyo today, Paris
    /// before it. Translations come from Apple's on-device models.
    private static let chineseTrip: [Sample] = [
        Sample(source: "zh-Hans", target: "ja",
               text: "退房后可以寄存行李吗？我们傍晚再来取。",
               translation: "チェックアウト後に荷物を預けられますか？私たちは夕方に取りに来ます。",
               hoursAgo: 0.2, isSaved: true),
        Sample(source: "ja", target: "zh-Hans",
               text: "朝食は2階のレストランで、7時から10時までです。",
               translation: "早餐在2楼的餐厅，时间是7点到10点。",
               hoursAgo: 1.4),
        Sample(source: "zh-Hans", target: "ja",
               text: "可以用支付宝付款吗？",
               translation: "アリペイで支払えますか？",
               hoursAgo: 3, isSaved: true),
        Sample(source: "zh-Hans", target: "ja",
               text: "请带我去浅草寺的雷门。",
               translation: "浅草寺の雷門まで連れて行ってください。",
               hoursAgo: 5, isSaved: true),
        Sample(source: "ja", target: "zh-Hans",
               text: "台風の影響で、明日の新幹線は午前中運休となります。",
               translation: "受台风影响，明天的新干线将在上午停运。",
               hoursAgo: 20),
        Sample(source: "zh-Hans", target: "ja",
               text: "我对甲壳类过敏。这道菜里有虾或者螃蟹吗？",
               translation: "甲殻類アレルギーなんです。この料理にエビとかカニ入ってますか？",
               hoursAgo: 26, isSaved: true),
        Sample(source: "zh-Hans", target: "en",
               text: "我的航班取消了，能帮我改签到明天最早的一班吗？",
               translation: "My flight has been canceled. Could you help me rebook for the earliest flight tomorrow?",
               hoursAgo: 49, isSaved: true),
        Sample(source: "en", target: "zh-Hans",
               text: "Your tax refund will be processed at the counter on the ground floor. Please have your passport and receipts ready.",
               translation: "您的税款退款将在一楼柜台办理，请准备好您的护照和收据。",
               hoursAgo: 53),
        Sample(source: "fr", target: "zh-Hans",
               text: "En raison d'une grève, le trafic sera fortement perturbé sur la ligne RER B ce jeudi.",
               translation: "由于罢工，本周四RER B线上的交通将受到严重干扰。",
               hoursAgo: 98),
        Sample(source: "zh-Hans", target: "fr",
               text: "今晚8点，露台还有两人位吗？",
               translation: "Y a-t-il encore deux places sur la terrasse à 20 heures ce soir ?",
               hoursAgo: 100, isSaved: true),
        Sample(source: "fr", target: "zh-Hans",
               text: "Le musée est fermé le mardi. Les billets réservés en ligne sont valables toute la journée.",
               translation: "博物馆周二关闭。在线预订的门票全天有效。",
               hoursAgo: 122),
    ]

    /// A traveller from Korea, newest first: Osaka today, Paris before it.
    /// Translations come from Apple's on-device models.
    private static let koreanTrip: [Sample] = [
        Sample(source: "ko", target: "ja",
               text: "체크아웃 후에 저녁까지 짐을 맡아 주실 수 있나요?",
               translation: "チェックアウト後に夕方まで荷物を預けていただけますか？",
               hoursAgo: 0.2, isSaved: true),
        Sample(source: "ja", target: "ko",
               text: "朝食は2階のレストランで、7時から10時までです。",
               translation: "아침 식사는 2층 레스토랑에서, 7시부터 10시까지입니다.",
               hoursAgo: 1.4),
        Sample(source: "ko", target: "ja",
               text: "카드로 결제할 수 있나요?",
               translation: "カードで決済できますか？",
               hoursAgo: 3, isSaved: true),
        Sample(source: "ko", target: "ja",
               text: "오사카성 공원까지 가 주세요.",
               translation: "大阪城公園まで行ってください。",
               hoursAgo: 5, isSaved: true),
        Sample(source: "ja", target: "ko",
               text: "台風の影響で、明日の新幹線は午前中運休となります。",
               translation: "태풍의 영향으로, 내일 신칸센은 오전 중 운휴됩니다.",
               hoursAgo: 20),
        Sample(source: "ko", target: "ja",
               text: "갑각류 알레르기가 있어요. 이 요리에 새우나 게가 들어가나요?",
               translation: "甲殻類のアレルギーがあります。この料理にエビやカニが入っていますか？",
               hoursAgo: 26, isSaved: true),
        Sample(source: "ko", target: "en",
               text: "비행기가 결항됐어요. 내일 첫 비행기로 바꿔 주실 수 있나요?",
               translation: "The flight has been canceled. Can you change it to the first flight tomorrow?",
               hoursAgo: 49, isSaved: true),
        Sample(source: "en", target: "ko",
               text: "Tax-free shopping is handled at the service counter on the first floor. Please bring your passport and receipts.",
               translation: "세금 면제 쇼핑은 1층 서비스 카운터에서 처리됩니다. 여권과 영수증을 지참해 주세요.",
               hoursAgo: 53),
        Sample(source: "fr", target: "ko",
               text: "En raison d'une grève, le trafic sera fortement perturbé sur la ligne RER B ce jeudi.",
               translation: "파업으로 인해 목요일 RER B 노선의 교통이 심하게 지연될 예정입니다.",
               hoursAgo: 98),
        Sample(source: "ko", target: "fr",
               text: "오늘 밤 8시에 두 명, 테라스 자리 있나요?",
               translation: "Y a-t-il deux places sur la terrasse ce soir à 20 heures ?",
               hoursAgo: 100, isSaved: true),
        Sample(source: "fr", target: "ko",
               text: "Le musée est fermé le mardi. Les billets réservés en ligne sont valables toute la journée.",
               translation: "박물관은 화요일에 휴관합니다. 온라인으로 예약한 티켓은 하루 종일 유효합니다.",
               hoursAgo: 122),
    ]

    /// A traveller from Germany, newest first: Tokyo today, Barcelona
    /// before it. Translations come from Apple's on-device models.
    private static let germanTrip: [Sample] = [
        Sample(source: "de", target: "ja",
               text: "Können wir nach dem Auschecken unser Gepäck bis zum Abend hierlassen?",
               translation: "チェックアウト後、荷物をここで夕方まで預けてもらえますか？",
               hoursAgo: 0.2, isSaved: true),
        Sample(source: "ja", target: "de",
               text: "朝食は2階のレストランで、7時から10時までです。",
               translation: "Das Frühstück findet im Restaurant im 2. Stock von 7 bis 10 Uhr statt.",
               hoursAgo: 1.4),
        Sample(source: "de", target: "ja",
               text: "Kann ich mit Karte bezahlen?",
               translation: "カードで支払えますか？",
               hoursAgo: 3, isSaved: true),
        Sample(source: "de", target: "ja",
               text: "Zum Meiji-Jingu, bitte.",
               translation: "明治神宮へお願いします。",
               hoursAgo: 5, isSaved: true),
        Sample(source: "ja", target: "de",
               text: "台風の影響で、明日の新幹線は午前中運休となります。",
               translation: "Aufgrund des Taifuns wird der Shinkansen morgen am Vormittag ausgesetzt.",
               hoursAgo: 20),
        Sample(source: "de", target: "ja",
               text: "Ich bin allergisch gegen Krebstiere. Sind in diesem Gericht Garnelen oder Krabben?",
               translation: "私は甲殻類にアレルギーがあります。この料理にはエビやカニが入っていますか？",
               hoursAgo: 26, isSaved: true),
        Sample(source: "de", target: "en",
               text: "Mein Flug wurde gestrichen. Können Sie mich auf den frühesten Flug morgen umbuchen?",
               translation: "My flight was cancelled. Can you rebook me for the earliest flight tomorrow?",
               hoursAgo: 49, isSaved: true),
        Sample(source: "en", target: "de",
               text: "Boarding for your flight to Tokyo begins at gate 23 at 9:40 p.m.",
               translation: "Der Einstieg für Ihren Flug nach Tokio beginnt um 21:40 Uhr am Gate 23.",
               hoursAgo: 53),
        Sample(source: "es", target: "de",
               text: "Debido a una huelga, el servicio de metro estará reducido este jueves.",
               translation: "Aufgrund eines Streiks wird der U-Bahn-Service diesen Donnerstag eingeschränkt sein.",
               hoursAgo: 98),
        Sample(source: "de", target: "es",
               text: "Ist heute Abend um 20 Uhr noch ein Tisch für zwei auf der Terrasse frei?",
               translation: "¿Hay todavía una mesa para dos en la terraza disponible esta noche a las 20 horas?",
               hoursAgo: 100, isSaved: true),
        Sample(source: "es", target: "de",
               text: "La Sagrada Família abre a las 9. Las entradas compradas en línea no se pueden cambiar.",
               translation: "Die Sagrada Família öffnet um 9 Uhr. Online gekaufte Tickets können nicht geändert werden.",
               hoursAgo: 122),
    ]

    /// A week of travel, newest first: Kyoto today, Berlin and Paris before
    /// it. Translations come from Apple's on-device models, so they match
    /// what the app itself would show.
    private static let sampleTrip: [Sample] = [
        Sample(source: "en", target: "ja",
               text: "Could I leave my luggage at the front desk after checkout? My train to Osaka leaves at 4 p.m.",
               translation: "チェックアウト後、フロントに荷物を預けてもよろしいでしょうか？ 私の大阪行きの電車は午後4時に出発します。",
               hoursAgo: 0.2),
        Sample(source: "ja", target: "en",
               text: "朝食会場は2階のレストランです。営業時間は6時30分から10時までとなっております。",
               translation: "The breakfast venue is the restaurant on the second floor. Business hours are from 6:30 to 10:00.",
               hoursAgo: 1.4),
        Sample(source: "ja", target: "en",
               text: "診察のご予約は明日午前10時で承りました。保険証とお薬手帳をお持ちください。",
               translation: "Your appointment for the medical examination is accepted at 10 a.m. tomorrow. Please bring your insurance card and medication notebook.",
               hoursAgo: 11),
        Sample(source: "en", target: "ja",
               text: "Is there a pharmacy near here that's open late?",
               translation: "この近くに遅くまで営業している薬局はありますか？",
               hoursAgo: 20, isSaved: true),
        Sample(source: "en", target: "ja",
               text: "I'm allergic to shellfish. Does this dish contain any shrimp or crab?",
               translation: "私は甲殻類にアレルギーがあります。 この料理にはエビやカニが含まれていますか？",
               hoursAgo: 26, isSaved: true),
        Sample(source: "en", target: "ja",
               text: "Hi, I'm in room 1204 and the Wi-Fi hasn't worked since last night, so could someone please take a look before my video call tomorrow morning?",
               translation: "こんにちは、1204号室におりますが、昨晩からWi‐Fiが機能しておらず、明日の朝のビデオ通話の前にご確認いただけませんでしょうか？",
               hoursAgo: 49),
        Sample(source: "en", target: "ja",
               text: "Please take me to Kyoto Station, Hachijo exit.",
               translation: "京都駅の八条出口まで連れて行ってください。",
               hoursAgo: 51, isSaved: true),
        Sample(source: "ja", target: "en",
               text: "強風の影響により、電車に30分程度の遅れが出ております。",
               translation: "Due to strong winds, the train is delayed by about 30 minutes.",
               hoursAgo: 53),
        Sample(source: "de", target: "en",
               text: "Die Schlüsselbox befindet sich links neben der Haustür, der Code lautet 4721. Beim Auschecken werfen Sie den Schlüssel bitte einfach in den Briefkasten.",
               translation: "The key box is to the left of the front door, the code is 4721. When checking out, please simply throw the key in the mailbox.",
               hoursAgo: 98),
        Sample(source: "en", target: "de",
               text: "Is this ticket valid on the S-Bahn to the airport, or do I need to buy a separate one?",
               translation: "Ist dieses Ticket mit der S-Bahn zum Flughafen gültig oder muss ich ein separates kaufen?",
               hoursAgo: 100, isSaved: true),
        Sample(source: "de", target: "en",
               text: "Bitte trennen Sie den Müll: Papier in die blaue Tonne, Verpackungen in die gelbe Tonne.",
               translation: "Please separate the garbage: paper in the blue bin, packaging in the yellow bin.",
               hoursAgo: 122),
        Sample(source: "fr", target: "en",
               text: "En raison d'une grève, le trafic sera fortement perturbé sur la ligne RER B ce jeudi.",
               translation: "Due to a strike, traffic will be severely disrupted on the RER B line this Thursday.",
               hoursAgo: 146),
        Sample(source: "en", target: "fr",
               text: "Could we have a table for two on the terrace at around 8 tonight?",
               translation: "Pourrions-nous avoir une table pour deux sur la terrasse vers 20 heures ce soir ?",
               hoursAgo: 150, isSaved: true),
    ]
    #endif
}
