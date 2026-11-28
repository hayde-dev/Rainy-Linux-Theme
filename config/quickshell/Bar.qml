import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import Quickshell.Networking

PanelWindow {
    id: bar
    property var modelData
    screen: modelData
    implicitHeight: 48
    color:"transparent"
            
    margins {
        top: 15;
        bottom: 0;
        left: 20;
        right: 20;
    }

    anchors {
        top: true
        left: true
        right: true
    }
            
    Glass{}

   
}

