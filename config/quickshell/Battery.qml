
import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Services.UPower
Label{
    id:battery
    property bool warned: false
    Timer{
        interval: 1000
        running: true
        repeat: true
        onTriggered: {
            let batterypercent = Math.round(UPower.devices.values[0].percentage * 100)
            if (UPower.onBattery == true){
                battery.text = "On battery, "+(batterypercent)+"%"
            }else{
                battery.text = "Charging, "+(batterypercent)+"%"
            }
            if (!battery.warned && batterypercent <= 10){
                Quickshell.execDetached(["notify-send","--urgency=critical","LOW BATTERY","You device battery is low! Plug in your device or it will automatically power off at 5%!"])
                Quickshell.execDetached(["brightnessctl", "-e4", "-n2", "set", "70%"])
                battery.warned = true
            }else if(batterypercent > 10){
                battery.warned = false
            }else if(batterypercent <= 5){
                Quickshell.execDetached(["systemctl","poweroff"])
                
            }
        }
    }
}
