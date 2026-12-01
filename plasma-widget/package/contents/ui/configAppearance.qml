import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: page

    property alias cfg_use24Hour: timeFormat.checked
    property alias cfg_weatherEnabled: weatherEnabled.checked
    property alias cfg_city1Weather: city1Weather.checked
    property alias cfg_city2Weather: city2Weather.checked
    property alias cfg_city3Weather: city3Weather.checked
    property alias cfg_city4Weather: city4Weather.checked

    QQC2.Switch {
        id: timeFormat
        Kirigami.FormData.label: i18n("Clock format")
        text: i18n("Use 24-hour time")
        checked: true
    }

    Kirigami.Separator { Kirigami.FormData.isSection: true }

    QQC2.Switch {
        id: weatherEnabled
        Kirigami.FormData.label: i18n("Weather")
        text: i18n("Enable live weather")
        checked: false
    }
    QQC2.Label {
        Layout.fillWidth: true
        Kirigami.FormData.label: i18n("Data source")
        text: i18n("Open-Meteo (no API key). Weather is requested only when enabled.")
        wrapMode: Text.WordWrap
        color: Kirigami.Theme.disabledTextColor
    }
    Kirigami.Separator { Kirigami.FormData.isSection: true }
    QQC2.CheckBox { id: city1Weather; Kirigami.FormData.label: i18n("Show weather for"); text: i18n("Slot 1"); checked: true }
    QQC2.CheckBox { id: city2Weather; text: i18n("Slot 2"); checked: true }
    QQC2.CheckBox { id: city3Weather; text: i18n("Slot 3"); checked: true }
    QQC2.CheckBox { id: city4Weather; text: i18n("Slot 4"); checked: true }
}
