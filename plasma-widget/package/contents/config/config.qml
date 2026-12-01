import QtQuick
import org.kde.plasma.configuration

ConfigModel {
    ConfigCategory {
        name: i18n("Cities")
        icon: "globe"
        source: "configCities.qml"
    }
    ConfigCategory {
        name: i18n("Appearance & weather")
        icon: "weather-clear"
        source: "configAppearance.qml"
    }
}
