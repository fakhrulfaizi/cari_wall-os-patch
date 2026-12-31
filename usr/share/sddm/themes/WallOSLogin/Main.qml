import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    color: "#071426"

    property string userName: "live"
    Repeater {
        model: userModel
        delegate: Item {
            Component.onCompleted: {
                if (index === 0 || model.name === userModel.lastUser)
                    root.userName = model.name
            }
        }
    }
    property int sessionIndex: sessionModel.lastIndex

    function doLogin() {
        if (password.text.length > 0)
            sddm.login(root.userName, password.text, root.sessionIndex >= 0 ? root.sessionIndex : 0)
    }

    gradient: Gradient {
        orientation: Gradient.Horizontal
        GradientStop { position: 0.0; color: "#050e1d" }
        GradientStop { position: 0.55; color: "#0d2b4d" }
        GradientStop { position: 1.0; color: "#081a30" }
    }

    Image {
        id: bg
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        property int idx: 0
        property var candidates: [
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg",
            "file:///usr/share/wallpapers/wall_os2.jpg"
        ]
        source: candidates[0]
        onStatusChanged: {
            if (status === Image.Error && idx < candidates.length - 1) {
                idx++
                source = candidates[idx]
            }
        }
    }

    Rectangle {
        anchors.fill: parent
        color: "black"
        opacity: bg.status === Image.Ready ? 0.12 : 0
    }

    Item {
        visible: bg.status !== Image.Ready
        anchors.right: parent.right
        width: parent.width * 0.48
        height: parent.height
        clip: true

        Repeater {
            model: 220
            Rectangle {
                x: (index % 10) * 92 + (Math.floor(index / 10) % 2) * 46 - 46
                y: Math.floor(index / 10) * 37
                width: 90
                height: 35
                color: "transparent"
                border.color: "#ffffff"
                border.width: 1
                opacity: 0.07
            }
        }
    }

    Canvas {
        visible: bg.status !== Image.Ready
        anchors.fill: parent
        onPaint: {
            var ctx = getContext("2d")
            var w = width
            var h = height
            ctx.clearRect(0, 0, w, h)

            ctx.fillStyle = "rgba(165,205,240,0.13)"
            ctx.beginPath()
            ctx.moveTo(w * 0.32, h * 0.58)
            ctx.bezierCurveTo(w * 0.58, h * 0.18, w * 0.74, h * 0.72, w, h * 0.30)
            ctx.lineTo(w, h * 0.52)
            ctx.bezierCurveTo(w * 0.74, h * 0.88, w * 0.58, h * 0.38, w * 0.32, h * 0.72)
            ctx.closePath()
            ctx.fill()

            ctx.fillStyle = "rgba(140,185,225,0.10)"
            ctx.beginPath()
            ctx.moveTo(w * 0.38, h * 0.78)
            ctx.bezierCurveTo(w * 0.62, h * 0.45, w * 0.78, h * 0.95, w, h * 0.62)
            ctx.lineTo(w, h * 0.82)
            ctx.bezierCurveTo(w * 0.78, h * 1.08, w * 0.62, h * 0.65, w * 0.38, h * 0.92)
            ctx.closePath()
            ctx.fill()
        }
    }

    component WallButton: Rectangle {
        id: btn
        property alias text: label.text
        signal clicked
        width: 92
        height: 33
        color: mouse.pressed ? "#a6a6a6" : "#c0c0c0"
        border.color: "#222222"
        border.width: 1

        Rectangle {
            anchors.fill: parent
            anchors.margins: 1
            color: "transparent"
            border.color: "#ffffff"
            border.width: 1
            opacity: 0.55
        }

        Text {
            id: label
            anchors.centerIn: parent
            color: "black"
            font.pixelSize: 14
        }

        MouseArea {
            id: mouse
            anchors.fill: parent
            onClicked: btn.clicked()
        }
    }

    Column {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 175
        spacing: 16




        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 390
            height: 158
            color: "#c0c0c0"
            border.color: "#222222"
            border.width: 1

            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                height: 29
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#000080" }
                    GradientStop { position: 1.0; color: "#1084d0" }
                }

                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 9
                    anchors.verticalCenter: parent.verticalCenter
                    text: "Wall OS"
                    color: "white"
                    font.pixelSize: 15
                    font.bold: true
                }
            }

            Text {
                x: 18
                y: 35
                text: "Username:"
                color: "#000000"
                font.pixelSize: 15
            }
            Text {
                x: 112
                y: 35
                text: root.userName
                color: "#000000"
                font.pixelSize: 15
                font.bold: true
            }
            Text {
                x: 18
                y: 63
                text: "Password:"
                color: "black"
                font.pixelSize: 15
            }

            TextField {
                id: password
                x: 112
                y: 57
                width: 252
                height: 28
                echoMode: TextInput.Password
                color: "black"
                font.pixelSize: 15
                focus: true
                background: Rectangle {
                    color: "white"
                    border.color: "#7a7a7a"
                    border.width: 1
                }
                Keys.onReturnPressed: root.doLogin()
                Keys.onEnterPressed: root.doLogin()
            }

            Text {
                id: message
                anchors.horizontalCenter: parent.horizontalCenter
                y: 89
                text: ""
                color: "#8b0000"
                font.pixelSize: 13
            }

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 16
                spacing: 10

                WallButton {
                    text: "OK"
                    onClicked: root.doLogin()
                }

                WallButton {
                    text: "Cancel"
                    onClicked: {
                        password.text = ""
                        message.text = ""
                        password.forceActiveFocus()
                    }
                }

                WallButton {
                    text: "Shutdown"
                    width: 104
                    onClicked: {
                        if (sddm.canPowerOff)
                            sddm.powerOff()
                    }
                }
            }
        }
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            message.text = "Password salah, cuba lagi"
            password.text = ""
            password.forceActiveFocus()
        }
        function onLoginSucceeded() {
            message.text = ""
        }
    }

    Component.onCompleted: password.forceActiveFocus()
}
