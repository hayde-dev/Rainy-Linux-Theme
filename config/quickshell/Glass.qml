import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
// import Qt6Compat.GraphicalEffects
import QtQuick.Effects
    Rectangle{

        id: glass
        anchors.fill: parent
        color: mainColor
        layer.enabled: true
        
        layer.effect: MultiEffect {
            source: parent
            anchors.fill: parent
            shadowEnabled: true
            shadowBlur: 1.0
            shadowOpacity: 1.0
            shadowColor: Qt.rgba(0.0, 0.0, 0.0, 1.0)
            shadowScale: 1.0
            autoPaddingEnabled: false
        }
    }
