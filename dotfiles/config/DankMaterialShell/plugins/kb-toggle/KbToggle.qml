import QtQuick
import Quickshell
import Quickshell.Io
import qs.Common
import qs.Widgets
import qs.Modules.Plugins

PluginComponent {
    id: root
    layerNamespacePlugin: "kb-toggle"

    property string layout: "??"

    function run(cmd, cb) {
        var p = proc.createObject(root, { command: cmd, callback: cb })
        p.running = true
    }

    Component {
        id: proc
        Process {
            property var callback
            stdout: SplitParser {
                onRead: line => {
                    if (callback) callback(line.trim())
                }
            }
            onExited: destroy()
        }
    }

    function refresh() {
        run([Qt.resolvedUrl("./current.sh")], function(out) {
            if (out.length) layout = out
        })
    }

    Component.onCompleted: refresh()

    Timer {
        interval: 1500
        repeat: true
        running: true
        onTriggered: refresh()
    }

    horizontalBarPill: Component {
        StyledText {
            text: layout
            font.pixelSize: Theme.fontSizeMedium
            color: Theme.surfaceText
            padding: Theme.spacingS

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: run([Qt.resolvedUrl("./toggle.sh")], function(_) {
                    refresh()
                })
            }
        }
    }

    verticalBarPill: horizontalBarPill
}
