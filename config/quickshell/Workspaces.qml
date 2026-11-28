import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
Label{
    property var workspaces: []
    id: workspacelist
    text: "<1>"
    Timer{
        interval: 100
        running: true
        repeat: true
        onTriggered: {
            Hyprland.refreshWorkspaces()
            workspaces = Hyprland.workspaces
            workspacelist.text = ""
            for (let i = 0; i < workspaces.values.length; i++){
                let curspace = workspaces.values[i].id
                if (curspace == Hyprland.focusedWorkspace.id){
                    workspacelist.text = workspacelist.text+"<"+curspace+"> "
                }else{
                    workspacelist.text = workspacelist.text+"["+curspace+"] "
                }
                
            }
        }
    }
}

