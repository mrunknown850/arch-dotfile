pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell
import "./pages"
import "./common"
import "../.."
import ".."

PopupWindow {
    id: root
    required property ControlPanel target
    required property var panelWindow

    property string page: "homePage"

    anchor {
        item: target
        edges: Edges.Bottom
        gravity: Edges.Bottom
        margins.bottom: -3
    }
    color: "transparent"

    grabFocus: false
    onVisibleChanged: target.isOpened = visible

    property int padding: 13
    implicitWidth: pageLoader.implicitWidth + padding * 2
    implicitHeight: pageLoader.implicitHeight + padding * 2
    Rectangle {
        anchors.fill: parent
        border.color: Theme.surfaceVariant
        color: Theme.surface
        radius: 7

        Loader {
            id: pageLoader

            anchors.centerIn: parent

            sourceComponent: {
                switch (root.page) {
                case "bluetooth":
                    return bluetooth;
                default:
                    return homePage;
                }
            }
        }
    }
    Component {
        id: homePage
        MainPage {
            panelWindow: root.panelWindow
            padding: root.padding
            onToPage: {
                root.page = arguments[0];
            }
        }
    }
    Component {
        id: bluetooth
        BluetoothPage {
            onBack: root.page = "homePage"
        }
    }
}
