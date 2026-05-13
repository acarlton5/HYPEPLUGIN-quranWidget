import QtQuick
import qs.Common
import qs.Modules.Plugins
import qs.Widgets

PluginSettings {
    id: root
    pluginId: "quranWidget"

    StyledRect {
        width: parent.width
        height: 1
        color: Theme.outlineVariant
    }

    StringSetting {
        settingKey: "refreshInterval"
        label: "Refresh Interval (minutes)"
        description: "Time before another Ayah is shown"
        defaultValue: "30"
    }

    StyledRect {
        width: parent.width
        height: 1
        color: Theme.outlineVariant
    }

    ToggleSetting {
        settingKey: "showTranslation"
        label: "Show Translation"
        description: "Shows the translation or the tafsir of the Ayah below it"
        defaultValue: true
    }

    SelectionSetting {
        settingKey: "translationEdition"
        label: "Translation Edition"
        description: "The language and edition of the translation"
        options: [
            {
                label: "Albanian: Efendi Nahi (Hasan Efendi Nahi)",
                value: "sq.nahi"
            },
            {
                label: "Albanian: Feti Mehdiu",
                value: "sq.mehdiu"
            },
            {
                label: "Albanian: Sherif Ahmeti",
                value: "sq.ahmeti"
            },
            {
                label: "Amharic: ሳዲቅ & ሳኒ ሐቢብ",
                value: "am.sadiq"
            },
            {
                label: "Arabic: Buck",
                value: "quran-buck"
            },
            {
                label: "Arabic: الـتـفـسـيـر الـوسـيـط (Tafseer Al-Waseet)",
                value: "ar.waseet"
            },
            {
                label: "Arabic: تفسير البغوي (Tafseer Al-Baghawi)",
                value: "ar.baghawi"
            },
            {
                label: "Arabic: تفسير الجلالين (Jalal ad-Din al-Mahalli and Jalal ad-Din as-Suyuti)",
                value: "ar.jalalayn"
            },
            {
                label: "Arabic: تفسير القرطبي (Tafseer Al Qurtubi)",
                value: "ar.qurtubi"
            },
            {
                label: "Arabic: تفسير المیسر (King Fahad Quran Complex)",
                value: "ar.muyassar"
            },
            {
                label: "Arabic: تنوير المقباس من تفسير بن عباس (Tafseer Tanwir al-Miqbas)",
                value: "ar.miqbas"
            },
            {
                label: "Arabic: عبد الباسط عبد الصمد المرتل (Abdul Basit)",
                value: "ar.abdulbasitmurattal"
            },
            {
                label: "Arabic: محمد صديق المنشاوي (Minshawi)",
                value: "ar.minshawi"
            },
            {
                label: "Arabic: محمد صديق المنشاوي (المجود) (Minshawy (Mujawwad))",
                value: "ar.minshawimujawwad"
            },
            {
                label: "Azerbaijani: Musayev (Alikhan Musayev)",
                value: "az.musayev"
            },
            {
                label: "Azerbaijani: Məmmədəliyev & Bünyadov (Vasim Mammadaliyev and Ziya Bunyadov)",
                value: "az.mammadaliyev"
            },
            {
                label: "Bangla: জহুরুল হক",
                value: "bn.hoque"
            },
            {
                label: "Bangla: মুহিউদ্দীন খান (Muhiuddin Khan)",
                value: "bn.bengali"
            },
            {
                label: "Bashkir: Kur'an - sa prevodom (značenja) na bosanski jezik, utemeljen na Ibn Kesirovom tumačenju, i kratki komentar (Quran translation by Muhamed Mehanovic)",
                value: "ba.mehanovic"
            },
            {
                label: "Berber: At Mensur",
                value: "ber.mensur"
            },
            {
                label: "Bosnian: Korkut (Besim Korkut)",
                value: "bs.korkut"
            },
            {
                label: "Bosnian: Mlivo (Mustafa Mlivo)",
                value: "bs.mlivo"
            },
            {
                label: "Bulgarian: Теофанов (Tzvetan Theophanov)",
                value: "bg.theophanov"
            },
            {
                label: "Burmese: Ghazi Muhammed Hashim (Translation by Ghazi Muhammed Hashim)",
                value: "my.ghazi"
            },
            {
                label: "Chechen: Chechen by Magomedov",
                value: "ce.magomedov"
            },
            {
                label: "Chinese: Ma Jian",
                value: "zh.jian"
            },
            {
                label: "Chinese: Ma Jian (Traditional) (Ma Jian)",
                value: "zh.majian"
            },
            {
                label: "Chinese: Ma Zhong Gang (马仲刚)",
                value: "zh.mazhonggang"
            },
            {
                label: "Czech: Hrbek (Preklad I. Hrbek)",
                value: "cs.hrbek"
            },
            {
                label: "Czech: Nykl (A. R. Nykl)",
                value: "cs.nykl"
            },
            {
                label: "Divehi: ދިވެހި (Office of the President of Maldives)",
                value: "dv.divehi"
            },
            {
                label: "Dutch: Keyzer (Salomo Keyzer)",
                value: "nl.keyzer"
            },
            {
                label: "Dutch: Leemhuis",
                value: "nl.leemhuis"
            },
            {
                label: "Dutch: Siregar",
                value: "nl.siregar"
            },
            {
                label: "English: Ahmed Ali",
                value: "en.ahmedali"
            },
            {
                label: "English: Ahmed Raza Khan",
                value: "en.ahmedraza"
            },
            {
                label: "English: Arberry (A. J. Arberry)",
                value: "en.arberry"
            },
            {
                label: "English: Asad (Muhammad Asad)",
                value: "en.asad"
            },
            {
                label: "English: Clear Qur'an - Talal Itani (Clear Qur'an by Talal Itani)",
                value: "en.itani"
            },
            {
                label: "English: Daryabadi (Abdul Majid Daryabadi)",
                value: "en.daryabadi"
            },
            {
                label: "English: Hilali & Khan (Muhammad Taqi-ud-Din al-Hilali and Muhammad Muhsin Khan)",
                value: "en.hilali"
            },
            {
                label: "English: Maududi (Abul Ala Maududi)",
                value: "en.maududi"
            },
            {
                label: "English: Mubarakpuri",
                value: "en.mubarakpuri"
            },
            {
                label: "English: Pickthall (Mohammed Marmaduke William Pickthall)",
                value: "en.pickthall"
            },
            {
                label: "English: Qarai",
                value: "en.qarai"
            },
            {
                label: "English: Qaribullah & Darwish (Hasan al-Fatih Qaribullah and Ahmad Darwish)",
                value: "en.qaribullah"
            },
            {
                label: "English: Saheeh International",
                value: "en.sahih"
            },
            {
                label: "English: Sarwar (Muhammad Sarwar)",
                value: "en.sarwar"
            },
            {
                label: "English: Shakir (Mohammad Habib Shakir)",
                value: "en.shakir"
            },
            {
                label: "English: Wahiduddin Khan",
                value: "en.wahiduddin"
            },
            {
                label: "English: Yusuf Ali (Abdullah Yusuf Ali)",
                value: "en.yusufali"
            },
            {
                label: "French: Hamidullah (Muhammad Hamidullah)",
                value: "fr.hamidullah"
            },
            {
                label: "German: Abu Rida (Abu Rida Muhammad ibn Ahmad ibn Rassoul)",
                value: "de.aburida"
            },
            {
                label: "German: Bubenheim & Elyas (A. S. F. Bubenheim and N. Elyas)",
                value: "de.bubenheim"
            },
            {
                label: "German: Khoury (Adel Theodor Khoury)",
                value: "de.khoury"
            },
            {
                label: "German: Zaidan (Amir Zaidan)",
                value: "de.zaidan"
            },
            {
                label: "Hausa: Gumi (Abubakar Mahmoud Gumi)",
                value: "ha.gumi"
            },
            {
                label: "Hindi: फ़ारूक़ ख़ान & अहमद (Muhammad Farooq Khan and Muhammad Ahmed)",
                value: "hi.farooq"
            },
            {
                label: "Hindi: फ़ारूक़ ख़ान & नदवी (Suhel Farooq Khan and Saifur Rahman Nadwi)",
                value: "hi.hindi"
            },
            {
                label: "Indonesian: Bahasa Indonesia (Unknown)",
                value: "id.indonesian"
            },
            {
                label: "Indonesian: Quraish Shihab (Muhammad Quraish Shihab et al.)",
                value: "id.muntakhab"
            },
            {
                label: "Indonesian: Tafsir Jalalayn",
                value: "id.jalalayn"
            },
            {
                label: "Italian: Piccardo (Hamza Roberto Piccardo)",
                value: "it.piccardo"
            },
            {
                label: "Japanese: Japanese (Unknown)",
                value: "ja.japanese"
            },
            {
                label: "Korean: Korean (Unknown)",
                value: "ko.korean"
            },
            {
                label: "Kurdish: ته‌فسیری ئاسان (Burhan Muhammad-Amin)",
                value: "ku.asan"
            },
            {
                label: "Malay: Basmeih (Abdullah Muhammad Basmeih)",
                value: "ms.basmeih"
            },
            {
                label: "Malayalam: അബ്ദുല്‍ ഹമീദ് & പറപ്പൂര്‍ (Cheriyamundam Abdul Hameed and Kunhi Mohammed Parappoor)",
                value: "ml.abdulhameed"
            },
            {
                label: "Malayalam: കാരകുന്ന് & എളയാവൂര്",
                value: "ml.karakunnu"
            },
            {
                label: "Norwegian: Einar Berg",
                value: "no.berg"
            },
            {
                label: "Pashto: عبدالولي",
                value: "ps.abdulwali"
            },
            {
                label: "Persian: Fooladvand - Hedayatfar",
                value: "fa.hedayatfarfooladvand"
            },
            {
                label: "Persian: آیتی (AbdolMohammad Ayati)",
                value: "fa.ayati"
            },
            {
                label: "Persian: الهی قمشه‌ای (Mahdi Elahi Ghomshei)",
                value: "fa.ghomshei"
            },
            {
                label: "Persian: انصاریان (Hussain Ansarian)",
                value: "fa.ansarian"
            },
            {
                label: "Persian: بهرام پور (Abolfazl Bahrampour)",
                value: "fa.bahrampour"
            },
            {
                label: "Persian: خرمدل (Mostafa Khorramdel)",
                value: "fa.khorramdel"
            },
            {
                label: "Persian: خرمشاهی (Baha'oddin Khorramshahi)",
                value: "fa.khorramshahi"
            },
            {
                label: "Persian: صادقی تهرانی",
                value: "fa.sadeqi"
            },
            {
                label: "Persian: صفوی",
                value: "fa.safavi"
            },
            {
                label: "Persian: فولادوند (Mohammad Mahdi Fooladvand)",
                value: "fa.fooladvand"
            },
            {
                label: "Persian: قرائتی",
                value: "fa.gharaati"
            },
            {
                label: "Persian: مجتبوی (Sayyed Jalaloddin Mojtabavi)",
                value: "fa.mojtabavi"
            },
            {
                label: "Persian: معزی (Mohammad Kazem Moezzi)",
                value: "fa.moezzi"
            },
            {
                label: "Persian: مکارم شیرازی (Naser Makarem Shirazi)",
                value: "fa.makarem"
            },
            {
                label: "Polish: Bielawskiego (Józefa Bielawskiego)",
                value: "pl.bielawskiego"
            },
            {
                label: "Portuguese: El-Hayek (Samir El-Hayek)",
                value: "pt.elhayek"
            },
            {
                label: "Romanian: Grigore (George Grigore)",
                value: "ro.grigore"
            },
            {
                label: "Russian: Абу Адель (Abu Adel)",
                value: "ru.abuadel"
            },
            {
                label: "Russian: Аль-Мунтахаб (Ministry of Awqaf, Egypt)",
                value: "ru.muntahab"
            },
            {
                label: "Russian: Крачковский (Ignaty Yulianovich Krachkovsky)",
                value: "ru.krachkovsky"
            },
            {
                label: "Russian: Кулиев (Elmir Kuliev)",
                value: "ru.kuliev"
            },
            {
                label: "Russian: Кулиев + ас-Саади",
                value: "ru.kuliev-alsaadi"
            },
            {
                label: "Russian: Османов (Magomed-Nuri Osmanovich Osmanov)",
                value: "ru.osmanov"
            },
            {
                label: "Russian: Порохова (V. Porokhova)",
                value: "ru.porokhova"
            },
            {
                label: "Russian: Саблуков (Gordy Semyonovich Sablukov)",
                value: "ru.sablukov"
            },
            {
                label: "Sindhi: امروٽي (Taj Mehmood Amroti)",
                value: "sd.amroti"
            },
            {
                label: "Sinhala: Naseem Ismail (Naseem Isamil and Masoor Maulana, Kaleel)",
                value: "si.naseemismail"
            },
            {
                label: "Somali: Abduh (Mahmud Muhammad Abduh)",
                value: "so.abduh"
            },
            {
                label: "Spanish: Asad (Muhammad Asad - Abdurrasak Pérez)",
                value: "es.asad"
            },
            {
                label: "Spanish: Bornez",
                value: "es.bornez"
            },
            {
                label: "Spanish: Cortes (Julio Cortes)",
                value: "es.cortes"
            },
            {
                label: "Spanish: Garcia",
                value: "es.garcia"
            },
            {
                label: "Swahili: Al-Barwani (Ali Muhsin Al-Barwani)",
                value: "sw.barwani"
            },
            {
                label: "Swedish: Bernström (Knut Bernström)",
                value: "sv.bernstrom"
            },
            {
                label: "Tajik: Оятӣ (AbdolMohammad Ayati)",
                value: "tg.ayati"
            },
            {
                label: "Tamil: ஜான் டிரஸ்ட் (Jan Turst Foundation)",
                value: "ta.tamil"
            },
            {
                label: "Tatar: Yakub Ibn Nugman",
                value: "tt.nugman"
            },
            {
                label: "Thai: ภาษาไทย (King Fahad Quran Complex)",
                value: "th.thai"
            },
            {
                label: "Turkish: Abdulbakî Gölpınarlı (Abdulbaki Golpinarli)",
                value: "tr.golpinarli"
            },
            {
                label: "Turkish: Alİ Bulaç",
                value: "tr.bulac"
            },
            {
                label: "Turkish: Diyanet Vakfı (Diyanet Vakfi)",
                value: "tr.vakfi"
            },
            {
                label: "Turkish: Diyanet İşleri (Diyanet Isleri)",
                value: "tr.diyanet"
            },
            {
                label: "Turkish: Edip Yüksel",
                value: "tr.yuksel"
            },
            {
                label: "Turkish: Elmalılı Hamdi Yazır (Elmalili Hamdi Yazir)",
                value: "tr.yazir"
            },
            {
                label: "Turkish: Suat Yıldırım (Suat Yildirim)",
                value: "tr.yildirim"
            },
            {
                label: "Turkish: Süleyman Ateş (Suleyman Ates)",
                value: "tr.ates"
            },
            {
                label: "Turkish: Öztürk (Yasar Nuri Ozturk)",
                value: "tr.ozturk"
            },
            {
                label: "Urdu: ابوالاعلی مودودی (Abul A'ala Maududi)",
                value: "ur.maududi"
            },
            {
                label: "Urdu: احمد رضا خان (Ahmed Raza Khan)",
                value: "ur.kanzuliman"
            },
            {
                label: "Urdu: احمد علی (Ahmed Ali)",
                value: "ur.ahmedali"
            },
            {
                label: "Urdu: جالندہری (Fateh Muhammad Jalandhry)",
                value: "ur.jalandhry"
            },
            {
                label: "Urdu: طاہر القادری (Tahir ul Qadri)",
                value: "ur.qadri"
            },
            {
                label: "Urdu: علامہ جوادی (Syed Zeeshan Haider Jawadi)",
                value: "ur.jawadi"
            },
            {
                label: "Urdu: محمد جوناگڑھی (Muhammad Junagarhi)",
                value: "ur.junagarhi"
            },
            {
                label: "Urdu: محمد حسین نجفی",
                value: "ur.najafi"
            },
            {
                label: "Uyghur: محمد صالح (Muhammad Saleh)",
                value: "ug.saleh"
            },
            {
                label: "Uzbek: Мухаммад Содик (Muhammad Sodik Muhammad Yusuf)",
                value: "uz.sodik"
            }
        ]
        defaultValue: "en.sahih"
    }

    StyledRect {
        width: parent.width
        height: 1
        color: Theme.outlineVariant
    }

    ToggleSetting {
        settingKey: "renderUnicode"
        label: "Unicode Rendering"
        description: "Enhanced rendering of the Arabic Ayah that may not work well with some fonts"
        defaultValue: true
    }
}

// TODO: flesh out settings further
