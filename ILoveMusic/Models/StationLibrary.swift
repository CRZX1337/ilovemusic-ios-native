// Station catalog — generated from ilovemusic.de listChannels.php, verified 2026-11-27.
// All stream endpoints are HTTPS and answer 200 audio/mpeg. No ATS exception required.
import SwiftUI

struct Station: Identifiable, Hashable {
    let id: String
    let channelID: String
    let name: String
    let shortName: String
    let tagline: String
    let category: String
    let streamURL: URL
    let logoURL: URL?
    let glyph: String
    let gradient: [Color]

    var accent: Color { gradient[0] }

    var gradientColors: [Color] { gradient + [gradient[0].opacity(0.15)] }

    var initials: String {
        let letters = shortName.split(separator: " ").compactMap { $0.first }
        return String(letters.prefix(2)).uppercased()
    }
}

enum StationLibrary {
    static let all: [Station] = [
        Station(
            id: "ilove2dance",
            channelID: "2",
            name: "I♥2 DANCE",
            shortName: "2 Dance",
            tagline: "Hands up, nonstop",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilove2dance/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_ilove2dance2_440x440.jpg")!,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF7A45"),
                Color(hex: "#E8316B"),
                Color(hex: "#2A0B23"),
            ]
        ),
        Station(
            id: "ilovebass",
            channelID: "39",
            name: "I♥BASS BY HBZ",
            shortName: "Bass By Hbz",
            tagline: "Peak-time energy",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovebass/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_ilovebasshbz4ohneicon_440x440.jpg")!,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF9E2C"),
                Color(hex: "#D62E6E"),
                Color(hex: "#2C0A1E"),
            ]
        ),
        Station(
            id: "top100-dance-charts-2026",
            channelID: "36",
            name: "I♥DANCE 2026",
            shortName: "Dance 2026",
            tagline: "Club ready around the clock",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_dance-2023-jahrescharts/?context=fHA6LTE=")!,
            logoURL: nil,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF5F6D"),
                Color(hex: "#7A2CFF"),
                Color(hex: "#170A2B"),
            ]
        ),
        Station(
            id: "ilovedancehistory",
            channelID: "26",
            name: "I♥DANCE HISTORY",
            shortName: "Dance History",
            tagline: "Hands up, nonstop",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovedancehistory/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_ilovedancehistory1_440x440.jpg")!,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF7A45"),
                Color(hex: "#E8316B"),
                Color(hex: "#2A0B23"),
            ]
        ),
        Station(
            id: "ilovehardstyle",
            channelID: "31",
            name: "I♥HARDSTYLE",
            shortName: "Hardstyle",
            tagline: "Peak-time energy",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovehardstyle/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_ilovehardstyle_2_440x440.jpg")!,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF9E2C"),
                Color(hex: "#D62E6E"),
                Color(hex: "#2C0A1E"),
            ]
        ),
        Station(
            id: "ilovemainstagemadness",
            channelID: "32",
            name: "I♥MAINSTAGE",
            shortName: "Mainstage",
            tagline: "Hands up, nonstop",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovemainstagemadness/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_mainstagemadness1_440x440.jpg")!,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF7A45"),
                Color(hex: "#E8316B"),
                Color(hex: "#2A0B23"),
            ]
        ),
        Station(
            id: "ilovemashup",
            channelID: "5",
            name: "I♥MASHUP",
            shortName: "Mashup",
            tagline: "Peak-time energy",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovemashup/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm_2024_ilovemashup1x1_01_440x440.jpg")!,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF9E2C"),
                Color(hex: "#D62E6E"),
                Color(hex: "#2C0A1E"),
            ]
        ),
        Station(
            id: "ilovepartyhard",
            channelID: "18",
            name: "I♥PARTY HARD",
            shortName: "Party Hard",
            tagline: "Club ready around the clock",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovepartyhard/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilovepartyhard2_440x440.jpg")!,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF5F6D"),
                Color(hex: "#7A2CFF"),
                Color(hex: "#170A2B"),
            ]
        ),
        Station(
            id: "ilovetomorrowland",
            channelID: "101",
            name: "I♥TOMORROWLAND",
            shortName: "Tomorrowland",
            tagline: "Hands up, nonstop",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-itomorrowland_one_world_radio_germany/")!,
            logoURL: nil,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF7A45"),
                Color(hex: "#E8316B"),
                Color(hex: "#2A0B23"),
            ]
        ),
        Station(
            id: "supercandy",
            channelID: "50",
            name: "SUPERCANDY RADIO",
            shortName: "Supercandy Radio",
            tagline: "Club ready around the clock",
            category: "Dance",
            streamURL: URL(string: "https://play.ilovemusic.de/supercandy/")!,
            logoURL: nil,
            glyph: "bolt.fill",
            gradient: [
                Color(hex: "#FF5F6D"),
                Color(hex: "#7A2CFF"),
                Color(hex: "#170A2B"),
            ]
        ),
        Station(
            id: "ilovehiphop",
            channelID: "4",
            name: "I♥HIP HOP",
            shortName: "Hip Hop",
            tagline: "Heavy rotation rap",
            category: "Hip Hop",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovehiphop/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_ilovehiphop1x1_1_440x440.jpg")!,
            glyph: "mic.fill",
            gradient: [
                Color(hex: "#6C5CE7"),
                Color(hex: "#2D1B69"),
                Color(hex: "#0B0821"),
            ]
        ),
        Station(
            id: "top100-hiphop-charts-2026",
            channelID: "35",
            name: "I♥HIP HOP 2026",
            shortName: "Hip Hop 2026",
            tagline: "Heavy rotation rap",
            category: "Hip Hop",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_hiphop-2023-jahrescharts/?context=fHA6LTE=")!,
            logoURL: nil,
            glyph: "mic.fill",
            gradient: [
                Color(hex: "#6C5CE7"),
                Color(hex: "#2D1B69"),
                Color(hex: "#0B0821"),
            ]
        ),
        Station(
            id: "ilovehiphophistory",
            channelID: "27",
            name: "I♥HIP HOP HISTORY",
            shortName: "Hip Hop History",
            tagline: "New school heat",
            category: "Hip Hop",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovehiphophistory/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilovehiphophistory1x1_01_440x440.jpg")!,
            glyph: "mic.fill",
            gradient: [
                Color(hex: "#4B6BFF"),
                Color(hex: "#7A2CE0"),
                Color(hex: "#0A0A24"),
            ]
        ),
        Station(
            id: "iloveusonlyrapradio",
            channelID: "17",
            name: "I♥US ONLY RAP RADIO",
            shortName: "Us Only Rap Radio",
            tagline: "Bars only, no filler",
            category: "Hip Hop",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_iloveusonlyrapradio/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_iloveusonly1x1_01_440x440.jpg")!,
            glyph: "mic.fill",
            gradient: [
                Color(hex: "#8E7BFF"),
                Color(hex: "#3B2A8C"),
                Color(hex: "#0D0A1F"),
            ]
        ),
        Station(
            id: "ilovedeutschrapbeste",
            channelID: "6",
            name: "I♥DEUTSCHRAP BESTE",
            shortName: "Deutschrap Beste",
            tagline: "Deutschrap, first",
            category: "Deutschrap",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovedeutschrapbeste/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_ilovedeutschrapbeste2_440x440.jpg")!,
            glyph: "text.quote",
            gradient: [
                Color(hex: "#B6FF3C"),
                Color(hex: "#1F6B3A"),
                Color(hex: "#08170E"),
            ]
        ),
        Station(
            id: "ilovedeutschrapfirst",
            channelID: "104",
            name: "I♥DEUTSCHRAP FIRST!",
            shortName: "Deutschrap First!",
            tagline: "Beste Tracks, keine Pause",
            category: "Deutschrap",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovedeutschrapfirst/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilovedeutschrapfirst1x1_02_440x440.jpg")!,
            glyph: "text.quote",
            gradient: [
                Color(hex: "#E9FF57"),
                Color(hex: "#2A7A2A"),
                Color(hex: "#0A1408"),
            ]
        ),
        Station(
            id: "iloverockradio",
            channelID: "41",
            name: "I♥ROCK RADIO",
            shortName: "Rock Radio",
            tagline: "Loud and unpolished",
            category: "Rock",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_iloveradiorock/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_iloveradiorock2_440x440.jpg")!,
            glyph: "guitars.fill",
            gradient: [
                Color(hex: "#FF3B30"),
                Color(hex: "#6A0F2E"),
                Color(hex: "#160305"),
            ]
        ),
        Station(
            id: "ilovebiggestpophits",
            channelID: "16",
            name: "I♥BIGGEST POP HITS",
            shortName: "Biggest Pop Hits",
            tagline: "Pop that stays",
            category: "Pop",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovenewpop/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_biggestpophits1x1_01_440x440.jpg")!,
            glyph: "sparkles",
            gradient: [
                Color(hex: "#FF6FB5"),
                Color(hex: "#FF9F45"),
                Color(hex: "#2A0F1E"),
            ]
        ),
        Station(
            id: "ilovekpop",
            channelID: "122",
            name: "I♥K-POP",
            shortName: "K-Pop",
            tagline: "Pop that stays",
            category: "Pop",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-ilovekpop/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_ilovekpop2_440x440.jpg")!,
            glyph: "sparkles",
            gradient: [
                Color(hex: "#FF6FB5"),
                Color(hex: "#FF9F45"),
                Color(hex: "#2A0F1E"),
            ]
        ),
        Station(
            id: "ilovesugarradio",
            channelID: "23",
            name: "I♥SUGAR RADIO",
            shortName: "Sugar Radio",
            tagline: "Big hooks, bigger choruses",
            category: "Pop",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovesugarradio/")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/hosts2024_robinschulz_440x440.jpg")!,
            glyph: "sparkles",
            gradient: [
                Color(hex: "#FF8FD0"),
                Color(hex: "#7A4BFF"),
                Color(hex: "#1D0A28"),
            ]
        ),
        Station(
            id: "ilovetrashpop",
            channelID: "29",
            name: "I♥TRASHPOP",
            shortName: "Trashpop",
            tagline: "Chart pop nonstop",
            category: "Pop",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovetrashpop/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilovetrashpop4_440x440.jpg")!,
            glyph: "sparkles",
            gradient: [
                Color(hex: "#FFD166"),
                Color(hex: "#FF5F91"),
                Color(hex: "#2A1206"),
            ]
        ),
        Station(
            id: "ilovechillhop",
            channelID: "20",
            name: "I♥CHILLHOP",
            shortName: "Chillhop",
            tagline: "Slow down a little",
            category: "Chill",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovechillhop/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_ilovechillhopmusic1_440x440.jpg")!,
            glyph: "leaf.fill",
            gradient: [
                Color(hex: "#3CC8C8"),
                Color(hex: "#1E4E8C"),
                Color(hex: "#04141C"),
            ]
        ),
        Station(
            id: "ilovechilloutbeats",
            channelID: "102",
            name: "I♥CHILLOUT BEATS",
            shortName: "Chillout Beats",
            tagline: "Soft focus sounds",
            category: "Chill",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-ichillout_beats/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_ilovechilloutbeats3_440x440.jpg")!,
            glyph: "leaf.fill",
            gradient: [
                Color(hex: "#5EE0C8"),
                Color(hex: "#2B5FA8"),
                Color(hex: "#04121B"),
            ]
        ),
        Station(
            id: "ilovemusicandchill",
            channelID: "10",
            name: "I♥MUSIC&CHILL",
            shortName: "Music&Chill",
            tagline: "Slow down a little",
            category: "Chill",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovemusicandchill/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_ilovemusic_chill10_440x440.jpg")!,
            glyph: "leaf.fill",
            gradient: [
                Color(hex: "#3CC8C8"),
                Color(hex: "#1E4E8C"),
                Color(hex: "#04141C"),
            ]
        ),
        Station(
            id: "ilovethebeach",
            channelID: "7",
            name: "I♥THE BEACH",
            shortName: "The Beach",
            tagline: "Soft focus sounds",
            category: "Chill",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovethebeach/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilovethebeach3_440x440.jpg")!,
            glyph: "leaf.fill",
            gradient: [
                Color(hex: "#5EE0C8"),
                Color(hex: "#2B5FA8"),
                Color(hex: "#04121B"),
            ]
        ),
        Station(
            id: "ilovethesun",
            channelID: "19",
            name: "I♥THE SUN",
            shortName: "The Sun",
            tagline: "Wind down, stay a while",
            category: "Chill",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovethesun/?context=fHA6LTE=")!,
            logoURL: nil,
            glyph: "leaf.fill",
            gradient: [
                Color(hex: "#3AA0FF"),
                Color(hex: "#123A6B"),
                Color(hex: "#040F1C"),
            ]
        ),
        Station(
            id: "ilove2000throwbacks",
            channelID: "37",
            name: "I♥2000+ THROWBACKS",
            shortName: "2000+ Throwbacks",
            tagline: "Back when it was better",
            category: "Throwbacks",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilove2000throwbacks/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilove2000throwbacks_1_440x440.jpg")!,
            glyph: "clock.arrow.circlepath",
            gradient: [
                Color(hex: "#5E8BFF"),
                Color(hex: "#8C2BD6"),
                Color(hex: "#0C0A22"),
            ]
        ),
        Station(
            id: "ilove2010throwbacks",
            channelID: "38",
            name: "I♥2010+ THROWBACKS",
            shortName: "2010+ Throwbacks",
            tagline: "Songs you forgot you loved",
            category: "Throwbacks",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilove2010throwbacks/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilove2010throwbacks_1_440x440.jpg")!,
            glyph: "clock.arrow.circlepath",
            gradient: [
                Color(hex: "#A56BFF"),
                Color(hex: "#3A1D8C"),
                Color(hex: "#120A24"),
            ]
        ),
        Station(
            id: "ilovehitshistory",
            channelID: "15",
            name: "I♥HITS HISTORY",
            shortName: "Hits History",
            tagline: "Songs you forgot you loved",
            category: "Throwbacks",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovehitshistory/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilovehitshistory1x1_01_440x440.jpg")!,
            glyph: "clock.arrow.circlepath",
            gradient: [
                Color(hex: "#A56BFF"),
                Color(hex: "#3A1D8C"),
                Color(hex: "#120A24"),
            ]
        ),
        Station(
            id: "ilovethe90s",
            channelID: "34",
            name: "I♥THE 90S",
            shortName: "The 90S",
            tagline: "One decade at a time",
            category: "Throwbacks",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovethe90s/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilovethe90s_2_440x440.jpg")!,
            glyph: "clock.arrow.circlepath",
            gradient: [
                Color(hex: "#7C6BFF"),
                Color(hex: "#B23AFF"),
                Color(hex: "#140A24"),
            ]
        ),
        Station(
            id: "ilovegreatesthits",
            channelID: "21",
            name: "I♥GREATEST HITS",
            shortName: "Greatest Hits",
            tagline: "The ones everybody knows",
            category: "Hits",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovegreatesthits/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_ilovegreatesthits_440x440.jpg")!,
            glyph: "chart.bar.fill",
            gradient: [
                Color(hex: "#FF4D8D"),
                Color(hex: "#FFA63D"),
                Color(hex: "#22070F"),
            ]
        ),
        Station(
            id: "top100-hits-2026-jahrescharts",
            channelID: "109",
            name: "I♥HITS 2026",
            shortName: "Hits 2026",
            tagline: "Hits on repeat",
            category: "Hits",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_hits-2023-jahrescharts/?context=fHA6LTE=")!,
            logoURL: nil,
            glyph: "chart.bar.fill",
            gradient: [
                Color(hex: "#FF7A7A"),
                Color(hex: "#FFC24D"),
                Color(hex: "#200A08"),
            ]
        ),
        Station(
            id: "ilovemalle",
            channelID: "25",
            name: "I♥MALLE",
            shortName: "Malle",
            tagline: "Hits on repeat",
            category: "Hits",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovemalle/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2025_ilovemalle1ohne_440x440.jpg")!,
            glyph: "chart.bar.fill",
            gradient: [
                Color(hex: "#FF7A7A"),
                Color(hex: "#FFC24D"),
                Color(hex: "#200A08"),
            ]
        ),
        Station(
            id: "ilovetop100charts",
            channelID: "9",
            name: "I♥TOP 100 CHARTS",
            shortName: "Top 100 Charts",
            tagline: "The ones everybody knows",
            category: "Hits",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovetop100charts/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilovetop100charts7_440x440.jpg")!,
            glyph: "chart.bar.fill",
            gradient: [
                Color(hex: "#FF4D8D"),
                Color(hex: "#FFA63D"),
                Color(hex: "#22070F"),
            ]
        ),
        Station(
            id: "iloveworkout",
            channelID: "33",
            name: "I♥WORKOUT",
            shortName: "Workout",
            tagline: "Nothing but singles",
            category: "Hits",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_iloveworkout/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_iloveworkout1x1_05_440x440.jpg")!,
            glyph: "chart.bar.fill",
            gradient: [
                Color(hex: "#FF5F6D"),
                Color(hex: "#FF2E93"),
                Color(hex: "#1F0512"),
            ]
        ),
        Station(
            id: "ilovexmas",
            channelID: "8",
            name: "I♥X-MAS",
            shortName: "X-Mas",
            tagline: "Nothing but singles",
            category: "Hits",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_ilovexmas/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_crangerweihnachtszauber2_quadrat_440x440.jpg")!,
            glyph: "chart.bar.fill",
            gradient: [
                Color(hex: "#FF5F6D"),
                Color(hex: "#FF2E93"),
                Color(hex: "#1F0512"),
            ]
        ),
        Station(
            id: "station",
            channelID: "301",
            name: "Hit-Quiz 1",
            shortName: "Hit-Quiz 1",
            tagline: "Three seconds is enough",
            category: "Quiz",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-hitquiz1/mp3-192/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_iloveradio1x1_white2_440x440.jpg")!,
            glyph: "questionmark.circle.fill",
            gradient: [
                Color(hex: "#7AE582"),
                Color(hex: "#1E7A5A"),
                Color(hex: "#05130C"),
            ]
        ),
        Station(
            id: "station-x",
            channelID: "302",
            name: "Hit-Quiz 2",
            shortName: "Hit-Quiz 2",
            tagline: "Play along live",
            category: "Quiz",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-hitquiz2/mp3-192/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_iloveradio1x1_white2_440x440.jpg")!,
            glyph: "questionmark.circle.fill",
            gradient: [
                Color(hex: "#37D3A3"),
                Color(hex: "#146B8C"),
                Color(hex: "#04121A"),
            ]
        ),
        Station(
            id: "station-x-x",
            channelID: "303",
            name: "Hit-Quiz 3",
            shortName: "Hit-Quiz 3",
            tagline: "Guess the track",
            category: "Quiz",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-hitquiz3/mp3-192/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_iloveradio1x1_white2_440x440.jpg")!,
            glyph: "questionmark.circle.fill",
            gradient: [
                Color(hex: "#3DDC97"),
                Color(hex: "#0E6E62"),
                Color(hex: "#04140F"),
            ]
        ),
        Station(
            id: "station-x-x-x",
            channelID: "304",
            name: "Hit-Quiz 4",
            shortName: "Hit-Quiz 4",
            tagline: "Three seconds is enough",
            category: "Quiz",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-hitquiz4/mp3-192/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_iloveradio1x1_white2_440x440.jpg")!,
            glyph: "questionmark.circle.fill",
            gradient: [
                Color(hex: "#7AE582"),
                Color(hex: "#1E7A5A"),
                Color(hex: "#05130C"),
            ]
        ),
        Station(
            id: "station-x-x-x-x",
            channelID: "305",
            name: "Hit-Quiz 5",
            shortName: "Hit-Quiz 5",
            tagline: "Play along live",
            category: "Quiz",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-hitquiz5/mp3-192/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_iloveradio1x1_white2_440x440.jpg")!,
            glyph: "questionmark.circle.fill",
            gradient: [
                Color(hex: "#37D3A3"),
                Color(hex: "#146B8C"),
                Color(hex: "#04121A"),
            ]
        ),
        Station(
            id: "station-x-x-x-x-x",
            channelID: "306",
            name: "Hit-Quiz 6",
            shortName: "Hit-Quiz 6",
            tagline: "Guess the track",
            category: "Quiz",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-hitquiz6/mp3-192/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_iloveradio1x1_white2_440x440.jpg")!,
            glyph: "questionmark.circle.fill",
            gradient: [
                Color(hex: "#3DDC97"),
                Color(hex: "#0E6E62"),
                Color(hex: "#04140F"),
            ]
        ),
        Station(
            id: "ilovehitquiz",
            channelID: "30",
            name: "I♥HIT-QUIZ",
            shortName: "Hit-Quiz",
            tagline: "Guess the track",
            category: "Quiz",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-ihit-quiz/mp3-192/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_ilovehitquiz2_1x1_440x440.jpg")!,
            glyph: "questionmark.circle.fill",
            gradient: [
                Color(hex: "#3DDC97"),
                Color(hex: "#0E6E62"),
                Color(hex: "#04140F"),
            ]
        ),
        Station(
            id: "alaafradio",
            channelID: "11",
            name: "Alaaf Radio",
            shortName: "Alaaf Radio",
            tagline: "Live from the event",
            category: "Live",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-alaafradio/?context=fHA6LTE=")!,
            logoURL: nil,
            glyph: "dot.radiowaves.left.and.right",
            gradient: [
                Color(hex: "#8FA3B8"),
                Color(hex: "#33465C"),
                Color(hex: "#0A0E13"),
            ]
        ),
        Station(
            id: "iloveradio",
            channelID: "1",
            name: "I LOVE RADIO",
            shortName: "I Love Radio",
            tagline: "Worth a detour",
            category: "Spezial",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm_iloveradio/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2026_iloveradio1x1_white2_440x440.jpg")!,
            glyph: "waveform",
            gradient: [
                Color(hex: "#FFB86B"),
                Color(hex: "#8C3A6B"),
                Color(hex: "#1A0A14"),
            ]
        ),
        Station(
            id: "ilovebueffelradio",
            channelID: "225",
            name: "I♥BÜFFELRADIO",
            shortName: "Büffelradio",
            tagline: "Something different",
            category: "Spezial",
            streamURL: URL(string: "https://play.ilovemusic.de/ilm-buffelradio/?context=fHA6LTE=")!,
            logoURL: URL(string: "https://ilovemusic.de/fileadmin/user_upload/ilm2024_ilovepartyhard2_440x440.jpg")!,
            glyph: "waveform",
            gradient: [
                Color(hex: "#FFB86B"),
                Color(hex: "#8C3A6B"),
                Color(hex: "#1A0A14"),
            ]
        ),
    ]

    static let categories: [String] = {
        var seen: [String] = []
        for station in all where !seen.contains(station.category) { seen.append(station.category) }
        return seen
    }()

    static func station(id: String) -> Station? { all.first { $0.id == id } }

    static func search(_ query: String) -> [Station] {
        let q = query.trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { return all }
        return all.filter { $0.name.localizedStandardContains(q) || $0.category.localizedStandardContains(q) || $0.tagline.localizedStandardContains(q) }
    }
}
