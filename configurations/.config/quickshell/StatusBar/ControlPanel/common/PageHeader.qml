import QtQuick
import QtQuick.Layouts
import "../.."
import "../../.."

RowLayout {
    id: root

    property string title: ""
    property bool haveToggle: true
    property bool isEnabled: true

    spacing: 8

    signal backClicked
    signal toggleClicked

    Rectangle {
        Layout.alignment: Qt.AlignVCenter
        color: backArea.containsMouse ? Qt.alpha(Theme.colorOnSurface, 0.1) : "transparent"
        Layout.preferredWidth: 30
        Layout.preferredHeight: 30
        radius: 7
        Behavior on color {
            ColorAnimation {
                duration: 140
            }
        }

        MouseArea {
            id: backArea
            anchors.fill: parent
            hoverEnabled: true
            onClicked: root.backClicked()
        }

        VectorIcon {
            anchors.centerIn: parent
            iconSrc: "../assets/tray/chevron.svg"
            size: 30
            rotation: 90
        }
    }

    Text {
        Layout.fillWidth: true
        text: root.title
        color: Theme.colorOnSurface
        font.pixelSize: 18
        font.bold: true
    }

    Rectangle {
        visible: root.haveToggle
        Layout.alignment: Qt.AlignVCenter
        Layout.preferredWidth: 24
        Layout.preferredHeight: 24
        color: "transparent"
        radius: 7
        MouseArea {
            id: toggleArea
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                root.isEnabled = !root.isEnabled;
                root.toggleClicked();
            }
        }

        VectorIcon {
            anchors.centerIn: parent
            iconSrc: `../assets/tray/toggle-${root.isEnabled ? "on" : "off"}.svg`
            fillColor: root.isEnabled ? Theme.primaryContainer : Theme.surfaceVariant
            size: 40
        }
    }
}
