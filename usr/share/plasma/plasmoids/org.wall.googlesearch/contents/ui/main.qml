import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.plasma.plasmoid
import org.kde.plasma.plasma5support as Plasma5Support
import org.kde.kirigami as Kirigami

PlasmoidItem {
    preferredRepresentation: fullRepresentation

    Plasma5Support.DataSource {
        id: executable
        engine: "executable"
        connectedSources: []
        onNewData: function(source) { disconnectSource(source) }
        function exec(cmd) { connectSource(cmd) }
    }

    compactRepresentation: Kirigami.Icon {
        source: "internet-web-browser"
    }

    fullRepresentation: RowLayout {
        spacing: 4
        Layout.minimumWidth: 130
        Layout.preferredWidth: 130
        Layout.maximumWidth: 130
        implicitWidth: 130

        Kirigami.Icon {
            source: "internet-web-browser"
            Layout.preferredWidth: 20
            Layout.preferredHeight: 20
        }

        QQC2.TextField {
            Layout.fillWidth: false
            Layout.minimumWidth: 106
            Layout.preferredWidth: 106
            Layout.maximumWidth: 106
            placeholderText: "Google Search"
            onAccepted: {
                if (text.trim() !== "") {
                    executable.exec("xdg-open https://www.google.com/search?q=" + encodeURIComponent(text))
                    text = ""
                }
            }
        }
    }
}
