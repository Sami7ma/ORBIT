import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

Kirigami.ScrollablePage {
    id: page
    title: i18n("Cities and time zones")

    property string cfg_city1Name: "Addis Ababa"
    property string cfg_city1TimeZone: "Africa/Addis_Ababa"
    property double cfg_city1FallbackOffset: 3.0
    property string cfg_city2Name: "London"
    property string cfg_city2TimeZone: "Europe/London"
    property double cfg_city2FallbackOffset: 0.0
    property string cfg_city3Name: "New York"
    property string cfg_city3TimeZone: "America/New_York"
    property double cfg_city3FallbackOffset: -5.0
    property string cfg_city4Name: "Tokyo"
    property string cfg_city4TimeZone: "Asia/Tokyo"
    property double cfg_city4FallbackOffset: 9.0

    ColumnLayout {
        width: page.width
        spacing: Kirigami.Units.largeSpacing

        Kirigami.InlineMessage {
            Layout.fillWidth: true
            text: i18n("Enter IANA time-zone names such as Africa/Addis_Ababa, Europe/London, or America/New_York. ORBIT synchronizes daylight-saving changes when online. The fallback offset is used if the time service cannot be reached.")
            type: Kirigami.MessageType.Information
        }

        QQC2.GroupBox {
            Layout.fillWidth: true
            title: i18n("Slot 1 · Primary")
            ColumnLayout {
                anchors.left: parent.left
                anchors.right: parent.right
                QQC2.Label { text: i18n("City label") }
                QQC2.TextField {
                    id: city1Name
                    Layout.fillWidth: true
                    text: page.cfg_city1Name
                    onTextEdited: page.cfg_city1Name = text
                }
                QQC2.Label { text: i18n("IANA time zone") }
                QQC2.TextField {
                    id: city1Zone
                    Layout.fillWidth: true
                    text: page.cfg_city1TimeZone
                    onTextEdited: page.cfg_city1TimeZone = text
                }
                QQC2.Label { text: i18n("Offline fallback UTC offset (hours)") }
                QQC2.SpinBox {
                    Layout.fillWidth: true
                    from: -1200
                    to: 1400
                    editable: true
                    value: Math.round(page.cfg_city1FallbackOffset * 100)
                    textFromValue: function(value) { return (value / 100).toFixed(2); }
                    valueFromText: function(text) { return Math.round(parseFloat(text) * 100); }
                    onValueModified: page.cfg_city1FallbackOffset = value / 100
                }
            }
        }

        QQC2.GroupBox {
            Layout.fillWidth: true
            title: i18n("Slot 2")
            ColumnLayout {
                anchors.left: parent.left
                anchors.right: parent.right
                QQC2.Label { text: i18n("City label") }
                QQC2.TextField { Layout.fillWidth: true; text: page.cfg_city2Name; onTextEdited: page.cfg_city2Name = text }
                QQC2.Label { text: i18n("IANA time zone") }
                QQC2.TextField { Layout.fillWidth: true; text: page.cfg_city2TimeZone; onTextEdited: page.cfg_city2TimeZone = text }
                QQC2.Label { text: i18n("Offline fallback UTC offset (hours)") }
                QQC2.SpinBox {
                    Layout.fillWidth: true; from: -1200; to: 1400; editable: true
                    value: Math.round(page.cfg_city2FallbackOffset * 100)
                    textFromValue: function(value) { return (value / 100).toFixed(2); }
                    valueFromText: function(text) { return Math.round(parseFloat(text) * 100); }
                    onValueModified: page.cfg_city2FallbackOffset = value / 100
                }
            }
        }

        QQC2.GroupBox {
            Layout.fillWidth: true
            title: i18n("Slot 3")
            ColumnLayout {
                anchors.left: parent.left
                anchors.right: parent.right
                QQC2.Label { text: i18n("City label") }
                QQC2.TextField { Layout.fillWidth: true; text: page.cfg_city3Name; onTextEdited: page.cfg_city3Name = text }
                QQC2.Label { text: i18n("IANA time zone") }
                QQC2.TextField { Layout.fillWidth: true; text: page.cfg_city3TimeZone; onTextEdited: page.cfg_city3TimeZone = text }
                QQC2.Label { text: i18n("Offline fallback UTC offset (hours)") }
                QQC2.SpinBox {
                    Layout.fillWidth: true; from: -1200; to: 1400; editable: true
                    value: Math.round(page.cfg_city3FallbackOffset * 100)
                    textFromValue: function(value) { return (value / 100).toFixed(2); }
                    valueFromText: function(text) { return Math.round(parseFloat(text) * 100); }
                    onValueModified: page.cfg_city3FallbackOffset = value / 100
                }
            }
        }

        QQC2.GroupBox {
            Layout.fillWidth: true
            title: i18n("Slot 4")
            ColumnLayout {
                anchors.left: parent.left
                anchors.right: parent.right
                QQC2.Label { text: i18n("City label") }
                QQC2.TextField { Layout.fillWidth: true; text: page.cfg_city4Name; onTextEdited: page.cfg_city4Name = text }
                QQC2.Label { text: i18n("IANA time zone") }
                QQC2.TextField { Layout.fillWidth: true; text: page.cfg_city4TimeZone; onTextEdited: page.cfg_city4TimeZone = text }
                QQC2.Label { text: i18n("Offline fallback UTC offset (hours)") }
                QQC2.SpinBox {
                    Layout.fillWidth: true; from: -1200; to: 1400; editable: true
                    value: Math.round(page.cfg_city4FallbackOffset * 100)
                    textFromValue: function(value) { return (value / 100).toFixed(2); }
                    valueFromText: function(text) { return Math.round(parseFloat(text) * 100); }
                    onValueModified: page.cfg_city4FallbackOffset = value / 100
                }
            }
        }
    }
}
