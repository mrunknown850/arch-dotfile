import QtQuick
import "../common/"
import "../../../API/"

Toggle {
    iconSrc: "../assets/actioncenter/vpn.svg"
    toggled: Tailscale.isConnected
    title: Tailscale.isConnected ? "Running" : "Stopped"
    onClicked: {
        Tailscale.toggle();
    }
}
