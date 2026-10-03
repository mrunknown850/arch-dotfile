import QtQuick
import Quickshell.Bluetooth
import "../common/"

ToggleLinker {
    id: root
    readonly property BluetoothAdapter adapter: Bluetooth.defaultAdapter

    function getStatus(): string {
        if (!root.adapter)
            return "off";
        if (root.adapter.state === BluetoothAdapterState.Disabled || root.adapter.state === BluetoothAdapterState.Disabling) {
            return "off";
        }

        for (const dev of root.adapter.devices.values) {
            if (dev.connected === true)
                return "connected";
        }
        return "idle";
    }

    title: {
        var status = root.getStatus();
        if (status === "connected")
            return "Connected";
        return "Bluetooth";
    }
    iconSrc: `../assets/actioncenter/bluetooth/bluetooth-${root.getStatus()}.svg`
    toggled: root.getStatus() === "off" ? false : true
    onClickedLeft: adapter.enabled = !adapter.enabled
}
