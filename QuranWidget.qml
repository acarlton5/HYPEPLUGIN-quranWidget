import QtQuick
import QtQuick.Controls
import Quickshell
import qs.Common
import qs.Modules.Plugins
import qs.Widgets

DesktopPluginComponent {
    id: root

    minWidth: 640
    minHeight: 360

    property real refreshInterval: (Number(pluginData.refreshInterval) || 30) * 60000
    property real bgOpacity: (pluginData.backgroundOpacity ?? 80) / 100
    property bool showTranslation: pluginData.showTranslation ?? true
    property string translationEdition: pluginData.translationEdition ?? "en.sahih"
    property bool renderUnicode: pluginData.renderUnicode ?? true

    property int ayahNumber: 0
    property int surahNumber: 1
    property int ayahSurahNumber: 1
    property string ayah: ""
    property string ayahTranslation: ""
    property string surah: ""

    Rectangle {
        anchors.fill: parent
        radius: Theme.cornerRadius
        color: Theme.withAlpha(Theme.surfaceContainer, root.bgOpacity)

        Column {
            anchors.fill: parent
            anchors.margins: Theme.spacingL

            DankFlickable {
                id: control
                width: parent.width
                height: parent.height - buttonRow.height
                clip: true
                contentHeight: column.height

                Item {
                    height: Math.max(control.height, column.height)

                    Column {
                        id: column
                        width: parent.width
                        anchors.centerIn: parent

                        Text {
                            width: control.width
                            horizontalAlignment: Text.AlignHCenter
                            wrapMode: Text.WordWrap
                            text: root.ayah
                            color: Theme.surfaceText
                            font.pixelSize: Theme.fontSizeLarge * 2
                        }
                        Text {
                            visible: root.showTranslation
                            width: control.width
                            horizontalAlignment: Text.AlignHCenter
                            wrapMode: Text.WordWrap
                            text: root.ayahTranslation
                            color: Theme.surfaceText
                            font.pixelSize: Theme.fontSizeLarge
                        }
                        Text {
                            width: control.width
                            horizontalAlignment: Text.AlignHCenter
                            wrapMode: Text.WordWrap
                            text: root.surah
                            color: Theme.surfaceText
                            font.pixelSize: Theme.fontSizeLarge * 1.25
                        }
                    }
                }
            }

            Row {
                id: buttonRow
                width: childrenRect.width
                topPadding: Theme.spacingS
                anchors {
                    horizontalCenter: parent.horizontalCenter
                }

                DankActionButton {
                    iconName: "arrow_back"
                    iconColor: root.ayahNumber > 1 ? Theme.primary : Theme.surfaceContainerHighest
                    enabled: root.ayahNumber > 1
                    buttonSize: 36
                    tooltipText: "Show previous Ayah"
                    tooltipSide: "top"
                    onClicked: {
                        if (root.ayahNumber > 1) {
                            root.ayahNumber--;
                            fetchAyah(false);
                        }
                    }
                }

                DankActionButton {
                    iconName: "arrow_forward"
                    iconColor: root.ayahNumber < 6236 ? Theme.primary : Theme.surfaceContainerHighest
                    enabled: root.ayahNumber < 6236
                    buttonSize: 36
                    tooltipText: "Show next Ayah"
                    tooltipSide: "top"
                    onClicked: {
                        if (root.ayahNumber < 6236) {
                            root.ayahNumber++;
                            fetchAyah(false);
                        }
                    }
                }

                DankActionButton {
                    iconName: "refresh"
                    iconColor: Theme.primary
                    buttonSize: 36
                    tooltipText: "Show another Ayah"
                    tooltipSide: "top"
                    onClicked: {
                        fetchAyah();
                    }
                }

                DankActionButton {
                    iconName: "captive_portal"
                    iconColor: Theme.primary
                    buttonSize: 36
                    tooltipText: "View in browser"
                    tooltipSide: "top"
                    onClicked: {
                        Quickshell.execDetached(["xdg-open", "https://quran.com/" + root.surahNumber + "/" + root.ayahSurahNumber]);
                    }
                }

                DankActionButton {
                    iconName: "book_2"
                    iconColor: Theme.primary
                    buttonSize: 36
                    tooltipText: "View tafseer (explanation) in browser"
                    tooltipSide: "top"
                    onClicked: {
                        Quickshell.execDetached(["xdg-open", "https://quran.com/" + root.surahNumber + "/" + root.ayahSurahNumber + "/tafsirs"]);
                    }
                }
            }
        }
    }

    Timer {
        id: refreshTimer
        interval: root.refreshInterval
        running: pluginService != null
        repeat: true
        triggeredOnStart: true
        onTriggered: fetchAyah()
    }

    onTranslationEditionChanged: {
        fetchAyah(false);
    }

    onRenderUnicodeChanged: {
        fetchAyah(false);
    }

    function fetchAyah(random = true) {
        if (!pluginService)
            return;
        if (random || root.ayahNumber == 0)
            root.ayahNumber = Math.ceil(Math.random() * 6236);

        var arabic = "quran-simple-enhanced";
        if (root.renderUnicode)
            var arabic = "quran-unicode";

        var xhr = new XMLHttpRequest();
        xhr.onreadystatechange = function () {
            if (xhr.status === 200) {
                var json = JSON.parse(xhr.responseText);
                if (json.code === 200) {
                    root.surahNumber = json.data[0].surah.number;
                    root.ayahSurahNumber = json.data[0].numberInSurah;
                    root.ayah = json.data[0].text;
                    root.ayahTranslation = json.data[1].text;
                    root.surah = json.data[0].surah.name + " (" + json.data[0].surah.englishName + ") " + json.data[0].surah.number + ":" + json.data[0].numberInSurah;
                }
            }
        };
        xhr.open("GET", "https://api.alquran.cloud/v1/ayah/" + root.ayahNumber + "/editions/" + arabic + "," + root.translationEdition);
        xhr.send();
    }
}
