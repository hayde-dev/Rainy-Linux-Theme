import Quickshell
import Quickshell.Io
import QtQuick
MouseArea {
    id: mouseArea
    anchors.fill: parent
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    property color hoverFontColor: "#ff000000"
    property color hoverFontOutline: "#ffffffff"
    onEntered:{
        parent.color = this.hoverFontColor
        parent.styleColor = this.hoverFontOutline
    }
    onExited:{
        parent.color = root.fontColor
        parent.styleColor = "#99000000"
    }
}