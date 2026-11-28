import Quickshell
import Quickshell.Io
import QtQuick

Label{

    property string format: "ddd MMM dd, hh:mm:ss AP"

    text: "Thu Jan 1, 00:00:00 AM"

    id: clock2
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: {
            let txt = Qt.formatDateTime(new Date(), format)
            clock2.text = txt
        }
    }
    
}
