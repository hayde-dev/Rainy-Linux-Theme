import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
Label{
    property string texticon: "⏻"
    property var buttid: poweroffbutt
    property int randamount: 0
    id:buttid
    font.family: "Symbols Nerd Font Mono"
    font.italic: false
    Timer{
        id:refresh
        interval:20
        running: true
        repeat: true
        onTriggered:{
            buttid.text = Math.round(Math.random() * 10)
            if (randamount < 20){
                randamount += 1
            }else{
                refresh.repeat = false
                buttid.text = texticon
            }
        }
    }
}