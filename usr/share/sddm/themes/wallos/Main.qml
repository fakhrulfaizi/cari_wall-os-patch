import QtQuick
import QtQuick.Controls

Item {
    id: root
    width: 640
    height: 480

    property string userName: userModel.lastUser
    property int sessionIndex: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0

    function doLogin() {
        errorText.text = ""
        sddm.login(root.userName, passwordField.text, root.sessionIndex)
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            errorText.text = "Password salah"
            passwordField.text = ""
            passwordField.forceActiveFocus()
        }
    }

    component WallButton: Rectangle {
        id: btn
        property string text: ""
        signal clicked()
        width: Math.max(84, label.implicitWidth + 24)
        height: 30
        color: mouse.pressed ? "#a0a0a0" : "#c0c0c0"
        border.color: "#404040"
        border.width: 2
        Text {
            id: label
            anchors.centerIn: parent
            text: btn.text
            color: "black"
            font.pixelSize: 14
        }
        MouseArea {
            id: mouse
            anchors.fill: parent
            onClicked: btn.clicked()
        }
    }

    Rectangle {
        anchors.fill: parent
        color: "#000080"
    }

    Image {
        anchors.fill: parent
        source: "wallos-desktop.jpg"
        fillMode: Image.Stretch
    }

    Rectangle {
        id: loginBox
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 170
        width: 360
        height: 145
        color: "#c0c0c0"
        border.color: "#404040"
        border.width: 2

        Rectangle {
            id: titleBar
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 28
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#000080" }
                GradientStop { position: 1.0; color: "#1084d0" }
            }
            Text {
                anchors.left: parent.left
                anchors.leftMargin: 8
                anchors.verticalCenter: parent.verticalCenter
                text: "Wall OS"
                color: "white"
                font.bold: true
                font.pixelSize: 15
            }
        }

        Column {
            anchors.top: titleBar.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: 14
            spacing: 12

            Row {
                spacing: 8
                Text {
                    width: 72
                    anchors.verticalCenter: parent.verticalCenter
                    text: "Password:"
                    color: "black"
                    font.pixelSize: 14
                }
                TextField {
                    id: passwordField
                    width: 220
                    height: 30
                    echoMode: TextInput.Password
                    color: "black"
                    font.pixelSize: 14
                    background: Rectangle {
                        color: "white"
                        border.color: "#808080"
                        border.width: 2
                    }
                    onAccepted: root.doLogin()
                    Keys.onEscapePressed: text = ""
                }
            }

            Text {
                id: errorText
                height: 16
                text: ""
                color: "#aa0000"
                font.pixelSize: 13
            }

            Item {
                width: parent.width
                height: 30
                Row {
                    anchors.centerIn: parent
                    spacing: 8
                    WallButton {
                        text: "OK"
                        onClicked: root.doLogin()
                    }
                    WallButton {
                        text: "Cancel"
                        onClicked: {
                            passwordField.text = ""
                            errorText.text = ""
                            passwordField.forceActiveFocus()
                        }
                    }
                    WallButton {
                        text: "Shutdown"
                        onClicked: askBox.visible = true
                    }
                }
            }
        }
    }

    Rectangle {
        id: askBox
        anchors.fill: parent
        color: "#66000000"
        visible: false

        MouseArea {
            anchors.fill: parent
        }

        Rectangle {
            anchors.centerIn: parent
           anchors.verticalCenterOffset: 170
            width: 340
            height: 135
            color: "#c0c0c0"
            border.color: "#404040"
            border.width: 2

            Rectangle {
                id: askTitle
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.right: parent.right
                height: 28
                gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#000080" }
                GradientStop { position: 1.0; color: "#1084d0" }
            }
                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 8
                    anchors.verticalCenter: parent.verticalCenter
                    text: "Wall OS"
                    color: "white"
                    font.bold: true
                    font.pixelSize: 15
                }
            }

            Column {
                anchors.top: askTitle.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.margins: 14
                spacing: 14

                Text {
                    text: "Nak buat apa?"
                    color: "black"
                    font.pixelSize: 15
                }

                Item {
                    width: parent.width
                    height: 30
                    Row {
                        anchors.centerIn: parent
                        spacing: 8
                        WallButton {
                            text: "Shut Down"
                            onClicked: sddm.powerOff()
                        }
                        WallButton {
                            text: "Restart"
                            onClicked: sddm.reboot()
                        }
                        WallButton {
                            text: "Cancel"
                            onClicked: askBox.visible = false
                        }
                    }
                }
            }
        }
    }

    Component.onCompleted: passwordField.forceActiveFocus()
}
