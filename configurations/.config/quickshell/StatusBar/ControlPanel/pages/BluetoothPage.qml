import QtQuick
import QtQuick.Layouts
import "../apps"
import "../common/"

ColumnLayout {
    id: root
    property int padding: 13
    property int minWidth: 300

    anchors.margins: root.padding
    spacing: 8
    width: minWidth

    signal back
    PageHeader {
        Layout.fillWidth: true
        title: "Bluetooth"
        onBackClicked: root.back()
    }
}
