import Quickshell
import Quickshell.Io
import QtQuick
Label{

    id: audio

    text:"Volume, XXX%"

    Process {

        id:volupdate

        // command:[]
        command:["wpctl", "get-volume", "@DEFAULT_AUDIO_SOURCE@"]//,"wpctl","get-volume","@DEFAULT_AUDIO_SINK@","|","awk","'{print $2}'"
        // command:["wpctl","get-volume","@DEFAULT_AUDIO_SINK@", "|", "awk", "{print $2}"]
        running: true
        stdout: StdioCollector{
            onStreamFinished: {
                let audiodata = this.text.split(" ")
                if (audiodata[2] && audiodata[2].includes("MUTED")){
                    audio.text = "Mic, OFF"
                }else{
                    audio.text = "Mic, "+Math.round(parseFloat(audiodata[1]) * 100)+"%"
                }
                // let audio = this.text.split(' ')
                // let newtext = ""
                // for (let i = 0; i < audio.length; i++){
                //     newtext = newtext+"1"
                // }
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
                Quickshell.execDetached(["pavucontrol"])
            }else if(mouse.button == 2){
                Quickshell.execDetached(["wpctl","set-mute","@DEFAULT_AUDIO_SOURCE@","toggle"])
            }
        }
    }
}
