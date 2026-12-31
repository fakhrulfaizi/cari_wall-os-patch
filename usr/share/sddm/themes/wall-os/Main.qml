import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import SddmComponents 2.0

Rectangle {
    width: 1024
    height: 768
    color: "#0a246a"

    Rectangle {
        width: 340
        height: 180
        anchors.centerIn: parent
        color: "#c0c0c0"
        border.color: "#ffffff"
        border.width: 2

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 12

            Rectangle {
                Layout.fillWidth: true
                height: 28
                color: "#000080"
                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 8
                    anchors.verticalCenter: parent.verticalCenter
                    text: "Wall OS"
                    color: "white"
                    font.bold: true
                }
            }

            RowLayout {
                spacing: 8
                Text { text: "Password:"; color: "black" }
                TextField {
                    id: password
                    Layout.fillWidth: true
                    echoMode: TextInput.Password
                    focus: true
                    onAccepted: sddm.login(userModel.lastUser, password.text, sessionModel.lastIndex)
                }
            }

            Text {
                id: errorText
                text: ""
                color: "red"
                font.pixelSize: 12
            }

            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: 10
                Button {
                    text: "OK"
                    onClicked: sddm.login(userModel.lastUser, password.text, sessionModel.lastIndex)
                }
                Button {
                    text: "Cancel"
                    onClicked: { password.text = ""; errorText.text = "" }
                }
                Button {
                    text: "Shutdown"
                    onClicked: sddm.powerOff()
                }
            }
        }
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            errorText.text = "Password salah, cuba lagi"
            password.text = ""
            password.focus = true
        }
    }
}
