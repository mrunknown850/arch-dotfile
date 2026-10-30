import QtQuick
import QtQuick.Layouts
import "../apps"
import "../../.."

GridLayout {
    id: root
    required property var panelWindow
    property int padding: 13
    property int spacing: 12

    anchors.margins: root.padding
    columns: 3
    rowSpacing: root.spacing * 1.3
    columnSpacing: root.spacing

    signal toPage(page: string)
    AppWifi {}
    AppBluetooth {
        onClickedRight: root.toPage("bluetooth")
    }
    AppVPN {}
    AppAwake {
        window: root.panelWindow
    }
    AppProjection {}
    AppAudio {
        Layout.columnSpan: 3
        Layout.fillWidth: true
    }
    AppBacklight {
        Layout.columnSpan: 3
        Layout.fillWidth: true
    }
}
