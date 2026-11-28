import Quickshell.Networking
import Quickshell
import Quickshell.Io
import QtQuick
Label{
    id: wifi
    Timer{
        interval: 5000
        running: true
        repeat: true
        onTriggered: {
            Networking.checkConnectivity() 
            wifi.text = Networking.connectivity
            let state = Networking.connectivity
            if (state == 0){
                wifi.text = "WIFI, Disconnected"
            }else if(state == 1){
                wifi.text = "WIFI, Unknown"
            }else if(state == 2){
                wifi.text = "WIFI, Connecting"
            }else if(state == 3){
                wifi.text = "WIFI, Not connected"
            }else if(state == 4){
                wifi.text = "WIFI, "+Networking.devices.values[0].networks.values[0].name+" ("+Networking.devices.values[0].name+")"
            }else{
                wifi.text = "what??"
            }
            
        }
    }

    Hyprlink{
        onClicked: (mouse)=>{
            if (mouse.button == Qt.LeftButton){
                Quickshell.execDetached(["cinnamon-settings","network"])
            }else if (mouse.button == Qt.RightButton){
                Quickshell.execDetached(["blueman-manager"])
            }
        }
    }
}
