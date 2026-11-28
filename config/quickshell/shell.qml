import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

ShellRoot{
    id: root

    property color mainColor: "#99aaaaaa"
    property color fontColor: "#ffffff"
    property int fontSize: 16
    
    Bar{
            id:topbar
             Row{

                id: rightmodules

                spacing: fontSize * .75

                anchors {
                    left: parent.left
                    leftMargin: 12
                    rightMargin: 12
                    verticalCenter: parent.verticalCenter
                }

                Clock{}

                WIFI{}

            }

            Row{

                id: centermodules

                spacing: fontSize * .75

                anchors {
                    centerIn: parent
                    leftMargin: 12
                    rightMargin: 12
                    verticalCenter: parent.verticalCenter
                }

                Workspaces{}

            }

            Row{

                id: leftmodules

                spacing: fontSize * .75

                anchors {
                    right: parent.right
                    leftMargin: 12
                    rightMargin: 12
                    verticalCenter: parent.verticalCenter
                }

                Battery{}

                Audio{}

                Mic{}

            }
        }
    Bar{
        id:bottombar
        anchors{
            top:false
            left:true
            right:true
            bottom:true
        }
        margins {
            top: 0
            bottom: 15
            left: 20
            right: 20
        }
        Row{

                id: powermodules

                spacing: fontSize

                anchors {
                    centerIn:parent
                    leftMargin: 12
                    rightMargin: 12
                    verticalCenter: parent.verticalCenter
                }
                SysButt{
                    buttid: poweroffbutt
                    texticon:" ⏻ "
                    Hyprlink{
                        hoverFontColor: "#ffff0000"
                        onClicked: {
                            Quickshell.execDetached(["systemctl","poweroff"])
                        }
                    }
                }
                SysButt{
                    buttid: rebootbutt
                    texticon:"  "
                    Hyprlink{
                        hoverFontColor: "#ffff0000"
                        onClicked: {
                            Quickshell.execDetached(["systemctl","reboot"])
                        }
                    }
                }
                SysButt{
                    buttid: logoutbutt
                    texticon:" 󱅞 "
                    Hyprlink{
                        hoverFontColor: "#ff0000ff"
                        onClicked: {
                            Hyprland.dispatch("hl.dsp.exit()")
                        }
                    }
                }
                SysButt{
                    buttid: lockbutt
                    texticon: "  "
                    Hyprlink{
                        hoverFontColor: "#ff0000ff"
                        onClicked: {
                            Quickshell.execDetached(["hyprlock"])
                        }
                    }
                }

            }
        }
}

        
