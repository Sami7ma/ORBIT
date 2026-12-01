import QtQuick

Item {
    id: root

    required property int cityIndex
    property string cityName: "City"
    property string timeValue: "--:--"
    property real progress: 0
    property bool selected: false
    property string weatherValue: ""
    signal activated(int index)

    implicitWidth: 104
    implicitHeight: 126

    Canvas {
        id: ring
        width: 88
        height: 88
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        property real progressValue: root.progress
        onProgressValueChanged: requestPaint()
        onPaint: {
            var ctx = getContext("2d");
            var cx = width / 2;
            var cy = height / 2;
            var radius = Math.min(width, height) / 2 - 7;
            ctx.clearRect(0, 0, width, height);
            ctx.beginPath();
            ctx.arc(cx, cy, radius, 0, Math.PI * 2, false);
            ctx.lineWidth = 7;
            ctx.strokeStyle = "#373737";
            ctx.stroke();
            ctx.beginPath();
            ctx.arc(cx, cy, radius, -Math.PI / 2,
                    -Math.PI / 2 + Math.PI * 2 * Math.max(0, Math.min(1, progressValue)), false);
            ctx.lineWidth = 7;
            ctx.lineCap = "round";
            ctx.strokeStyle = "#FFD21A";
            ctx.stroke();
        }
    }

    Text {
        anchors.centerIn: ring
        text: root.timeValue
        color: "#F5F5F5"
        font.pixelSize: 17
        font.weight: Font.Medium
        font.letterSpacing: -0.5
    }

    Rectangle {
        anchors.fill: ring
        radius: width / 2
        color: "transparent"
        border.width: root.selected ? 1 : 0
        border.color: "#7A6418"
    }

    Text {
        anchors.top: ring.bottom
        anchors.topMargin: 7
        anchors.horizontalCenter: parent.horizontalCenter
        width: parent.width
        text: root.cityName
        color: root.selected ? "#FFD21A" : "#B7B7B7"
        font.pixelSize: 11
        font.weight: root.selected ? Font.DemiBold : Font.Normal
        horizontalAlignment: Text.AlignHCenter
        elide: Text.ElideRight
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.activated(root.cityIndex)
        cursorShape: Qt.PointingHandCursor
    }
}
