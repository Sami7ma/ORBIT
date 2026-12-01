import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.plasma.plasmoid

import "time.js" as Time
import "weather.js" as Weather

PlasmoidItem {
    id: root

    implicitWidth: 568
    implicitHeight: 278
    switchWidth: 568
    switchHeight: 278

    property var nowMs: Date.now()
    property int selectedCity: 0
    property var timeSync: [null, null, null, null]
    property var weatherState: [null, null, null, null]
    property string syncStatus: "Starting"

    function cityName(index) {
        var names = [Plasmoid.configuration.city1Name, Plasmoid.configuration.city2Name,
                     Plasmoid.configuration.city3Name, Plasmoid.configuration.city4Name];
        return String(names[index] || "City " + (index + 1));
    }

    function cityTimeZone(index) {
        var zones = [Plasmoid.configuration.city1TimeZone, Plasmoid.configuration.city2TimeZone,
                     Plasmoid.configuration.city3TimeZone, Plasmoid.configuration.city4TimeZone];
        return String(zones[index] || "Etc/UTC").trim();
    }

    function fallbackOffset(index) {
        var offsets = [Plasmoid.configuration.city1FallbackOffset,
                       Plasmoid.configuration.city2FallbackOffset,
                       Plasmoid.configuration.city3FallbackOffset,
                       Plasmoid.configuration.city4FallbackOffset];
        return Number(offsets[index] || 0);
    }

    function cityWeatherEnabled(index) {
        var flags = [Plasmoid.configuration.city1Weather, Plasmoid.configuration.city2Weather,
                     Plasmoid.configuration.city3Weather, Plasmoid.configuration.city4Weather];
        return Boolean(Plasmoid.configuration.weatherEnabled && flags[index]);
    }

    function clockDate(index) {
        return Time.syncedWallTime(timeSync[index], nowMs, fallbackOffset(index));
    }

    function cityTime(index) {
        return Time.timeText(clockDate(index), Plasmoid.configuration.use24Hour);
    }

    function cityProgress(index) {
        return Time.dayProgress(clockDate(index));
    }

    function replaceTimeSync(index, value) {
        var copy = timeSync.slice(0);
        copy[index] = value;
        timeSync = copy;
    }

    function replaceWeather(index, value) {
        var copy = weatherState.slice(0);
        copy[index] = value;
        weatherState = copy;
    }

    function syncCityTime(index) {
        var zone = cityTimeZone(index);
        if (!zone) return;
        var xhr = new XMLHttpRequest();
        xhr.open("GET", "https://timeapi.io/api/Time/current/zone?timeZone=" + encodeURIComponent(zone));
        xhr.timeout = 12000;
        xhr.onreadystatechange = function() {
            if (xhr.readyState !== XMLHttpRequest.DONE) return;
            if (xhr.status >= 200 && xhr.status < 300) {
                try {
                    var parsed = JSON.parse(xhr.responseText);
                    replaceTimeSync(index, Time.fromApiPayload(parsed, Date.now()));
                    syncStatus = "Synced";
                } catch (error) {
                    syncStatus = "Using fallback";
                }
            } else {
                syncStatus = "Using fallback";
            }
        };
        xhr.ontimeout = function() { syncStatus = "Using fallback"; };
        xhr.onerror = function() { syncStatus = "Using fallback"; };
        xhr.send();
    }

    function syncAllTimes() {
        for (var index = 0; index < 4; index++) syncCityTime(index);
    }

    function refreshWeather(index) {
        if (!cityWeatherEnabled(index)) {
            replaceWeather(index, null);
            return;
        }
        var city = cityName(index).trim();
        if (!city) return;

        var lookup = new XMLHttpRequest();
        lookup.open("GET", "https://geocoding-api.open-meteo.com/v1/search?name=" +
                    encodeURIComponent(city) + "&count=1&language=en&format=json");
        lookup.timeout = 12000;
        lookup.onreadystatechange = function() {
            if (lookup.readyState !== XMLHttpRequest.DONE) return;
            if (lookup.status < 200 || lookup.status >= 300) {
                replaceWeather(index, { error: true });
                return;
            }
            try {
                var data = JSON.parse(lookup.responseText);
                if (!data.results || data.results.length === 0) {
                    replaceWeather(index, { error: true });
                    return;
                }
                var place = data.results[0];
                var lat = Number(place.latitude);
                var lon = Number(place.longitude);
                if (!Number.isFinite(lat) || !Number.isFinite(lon) || Math.abs(lat) > 90 || Math.abs(lon) > 180) {
                    replaceWeather(index, { error: true });
                    return;
                }
                fetchWeather(index, lat, lon);
            } catch (error) {
                replaceWeather(index, { error: true });
            }
        };
        lookup.ontimeout = function() { replaceWeather(index, { error: true }); };
        lookup.onerror = function() { replaceWeather(index, { error: true }); };
        lookup.send();
    }

    function fetchWeather(index, latitude, longitude) {
        var url = "https://api.open-meteo.com/v1/forecast?latitude=" + latitude +
                  "&longitude=" + longitude +
                  "&current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m,is_day" +
                  "&timezone=auto";
        var xhr = new XMLHttpRequest();
        xhr.open("GET", url);
        xhr.timeout = 12000;
        xhr.onreadystatechange = function() {
            if (xhr.readyState !== XMLHttpRequest.DONE) return;
            if (xhr.status < 200 || xhr.status >= 300) {
                replaceWeather(index, { error: true });
                return;
            }
            try {
                var data = JSON.parse(xhr.responseText);
                if (!data.current) throw new Error("No current weather in response");
                replaceWeather(index, {
                    temperature: Math.round(data.current.temperature_2m),
                    feelsLike: Math.round(data.current.apparent_temperature),
                    humidity: Math.round(data.current.relative_humidity_2m),
                    wind: Math.round(data.current.wind_speed_10m),
                    code: Number(data.current.weather_code),
                    isDay: Number(data.current.is_day) === 1,
                    description: Weather.description(Number(data.current.weather_code)),
                    symbol: Weather.symbol(Number(data.current.weather_code), Number(data.current.is_day) === 1)
                });
            } catch (error) {
                replaceWeather(index, { error: true });
            }
        };
        xhr.ontimeout = function() { replaceWeather(index, { error: true }); };
        xhr.onerror = function() { replaceWeather(index, { error: true }); };
        xhr.send();
    }

    function refreshAllWeather() {
        for (var index = 0; index < 4; index++) refreshWeather(index);
    }

    function selectedWeather() {
        return weatherState[selectedCity];
    }

    onSelectedCityChanged: nowMs = Date.now()

    Timer {
        interval: 1000
        repeat: true
        running: true
        onTriggered: root.nowMs = Date.now()
    }
    Timer {
        interval: 300000
        repeat: true
        running: true
        onTriggered: root.syncAllTimes()
    }
    Timer {
        interval: 900000
        repeat: true
        running: Plasmoid.configuration.weatherEnabled
        onTriggered: root.refreshAllWeather()
    }

    Component.onCompleted: {
        syncAllTimes();
        refreshAllWeather();
    }

    Connections {
        target: Plasmoid.configuration
        function onWeatherEnabledChanged() { root.refreshAllWeather(); }
        function onCity1NameChanged() { root.refreshAllWeather(); root.syncCityTime(0); }
        function onCity2NameChanged() { root.refreshAllWeather(); root.syncCityTime(1); }
        function onCity3NameChanged() { root.refreshAllWeather(); root.syncCityTime(2); }
        function onCity4NameChanged() { root.refreshAllWeather(); root.syncCityTime(3); }
        function onCity1WeatherChanged() { root.refreshWeather(0); }
        function onCity2WeatherChanged() { root.refreshWeather(1); }
        function onCity3WeatherChanged() { root.refreshWeather(2); }
        function onCity4WeatherChanged() { root.refreshWeather(3); }
        function onCity1TimeZoneChanged() { root.replaceTimeSync(0, null); root.syncCityTime(0); }
        function onCity2TimeZoneChanged() { root.replaceTimeSync(1, null); root.syncCityTime(1); }
        function onCity3TimeZoneChanged() { root.replaceTimeSync(2, null); root.syncCityTime(2); }
        function onCity4TimeZoneChanged() { root.replaceTimeSync(3, null); root.syncCityTime(3); }
    }

    compactRepresentation: Item {
        implicitWidth: 94
        implicitHeight: 38
        Rectangle {
            anchors.fill: parent
            radius: 19
            color: "#171717"
            border.color: "#383838"
            border.width: 1
        }
        Row {
            anchors.centerIn: parent
            spacing: 7
            Rectangle {
                width: 7
                height: 7
                radius: 4
                color: "#FFD21A"
                anchors.verticalCenter: parent.verticalCenter
            }
            Text {
                text: root.cityTime(0)
                color: "#F6F6F6"
                font.pixelSize: 14
                font.weight: Font.DemiBold
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    fullRepresentation: Item {
        implicitWidth: 568
        implicitHeight: 278

        Rectangle {
            id: glass
            anchors.fill: parent
            radius: 32
            color: "#171717"
            border.color: "#343434"
            border.width: 1
        }

        Rectangle {
            anchors.fill: glass
            anchors.margins: 1
            radius: 31
            color: "transparent"
            border.color: "#202020"
            border.width: 1
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.leftMargin: 25
            anchors.rightMargin: 25
            anchors.topMargin: 18
            anchors.bottomMargin: 18
            spacing: 11

            RowLayout {
                Layout.fillWidth: true
                spacing: 8
                Text {
                    text: "ORBIT"
                    color: "#F4F4F4"
                    font.pixelSize: 11
                    font.weight: Font.Bold
                    font.letterSpacing: 2.2
                }
                Rectangle {
                    width: 4
                    height: 4
                    radius: 2
                    color: "#FFD21A"
                }
                Text {
                    text: "WORLD CLOCK"
                    color: "#858585"
                    font.pixelSize: 9
                    font.letterSpacing: 1.2
                }
                Item { Layout.fillWidth: true }
                Text {
                    text: root.syncStatus.toUpperCase()
                    color: root.syncStatus === "Synced" ? "#B9A24B" : "#777777"
                    font.pixelSize: 9
                    font.letterSpacing: 0.8
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignHCenter
                spacing: 15

                Repeater {
                    model: 4
                    delegate: ClockRing {
                        required property int index
                        cityIndex: index
                        cityName: root.cityName(index)
                        timeValue: root.cityTime(index)
                        progress: root.cityProgress(index)
                        selected: root.selectedCity === index
                        onActivated: function(cityIndex) { root.selectedCity = cityIndex; }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#2D2D2D"
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12
                ColumnLayout {
                    spacing: 1
                    Text {
                        text: root.cityTime(root.selectedCity)
                        color: "#F5F5F5"
                        font.pixelSize: 34
                        font.weight: Font.Light
                        font.letterSpacing: -1.5
                    }
                    Text {
                        text: root.cityName(root.selectedCity).toUpperCase() + "  ·  " +
                              Time.dateText(root.clockDate(root.selectedCity))
                        color: "#858585"
                        font.pixelSize: 9
                        font.letterSpacing: 0.6
                    }
                }
                Item { Layout.fillWidth: true }
                Rectangle {
                    visible: Plasmoid.configuration.weatherEnabled && root.cityWeatherEnabled(root.selectedCity)
                    radius: 16
                    color: "#222222"
                    border.color: "#333333"
                    border.width: 1
                    implicitWidth: weatherContent.implicitWidth + 22
                    implicitHeight: 42
                    RowLayout {
                        id: weatherContent
                        anchors.centerIn: parent
                        spacing: 7
                        Text {
                            text: root.selectedWeather() && !root.selectedWeather().error ? root.selectedWeather().symbol : "·"
                            color: "#FFD21A"
                            font.pixelSize: 20
                            SequentialAnimation on opacity {
                                running: root.selectedWeather() !== null && !root.selectedWeather().error
                                loops: Animation.Infinite
                                NumberAnimation { to: 0.72; duration: 1200; easing.type: Easing.InOutSine }
                                NumberAnimation { to: 1.0; duration: 1200; easing.type: Easing.InOutSine }
                            }
                        }
                        ColumnLayout {
                            spacing: 0
                            Text {
                                text: root.selectedWeather() && !root.selectedWeather().error ?
                                      root.selectedWeather().temperature + "°" : "Weather"
                                color: "#F4F4F4"
                                font.pixelSize: 15
                                font.weight: Font.DemiBold
                            }
                            Text {
                                text: root.selectedWeather() && !root.selectedWeather().error ?
                                      root.selectedWeather().description : "Waiting for data"
                                color: "#888888"
                                font.pixelSize: 9
                            }
                            Text {
                                text: "Open-Meteo"
                                color: "#666666"
                                font.pixelSize: 7
                            }
                        }
                    }
                }
            }
        }

        // Soft moving highlight: deliberately restrained so it doesn't distract from the clock.
        Rectangle {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 1
            radius: 1
            color: "#5B512C"
            opacity: 0.18
            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation { to: 0.38; duration: 2200; easing.type: Easing.InOutSine }
                NumberAnimation { to: 0.14; duration: 2200; easing.type: Easing.InOutSine }
            }
        }
    }
}
