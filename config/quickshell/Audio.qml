import Quickshell
import Quickshell.Io
import QtQuick
Label{

    id: audio

    text:"Volume, XXX%"

    Process {

        id:volupdate

        
        command:["wpctl", "get-volume", "@DEFAULT_AUDIO_SINK@"]
        running: true
        stdout: StdioCollector{
            onStreamFinished: {
                let audiodata = this.text.split(" ")
                if (audiodata[2] && audiodata[2].includes("MUTED")){
                    
                    audio.text = "Volume, OFF"
                }else{
                    audio.text = "Volume, "+Math.round(parseFloat(audiodata[1]) * 100)+"%"
                }
            }

        }
    }

    Timer{
        interval:100

        running: true

        repeat: true

        onTriggered: volupdate.running = true
    }

    Hyprlink{
        onClicked:(mouse)=>{
            if (mouse.button == Qt.LeftButton){
                Quickshell.execDetached(["cinnamon-settings","sound"])
            }else if(mouse.button == 2){
                Quickshell.execDetached(["wpctl","set-mute","@DEFAULT_AUDIO_SINK@","toggle"])
            }
        }
    }

}
