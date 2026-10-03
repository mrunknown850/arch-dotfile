pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    property bool isConnected

    function toggle(): void {
        if (isConnected)
            root.disconnect();
        else
            root.connect();
    }

    function update(): void {
        getStatus.running = true;
    }

    function connect(): void {
        connect.running = true;
    }

    function disconnect(): void {
        disconnect.running = true;
    }

    Process {
        id: connect
        command: ["tailscale", "up"]
        onExited: root.update()
    }

    Process {
        id: disconnect
        command: ["tailscale", "down"]
        onExited: root.update()
    }

    Process {
        id: getStatus
        command: ["tailscale", "status", "--json"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const output = this.text.trim();
                const json = JSON.parse(output);
                root.isConnected = json.BackendState === "Running";
            }
        }
    }
}
