import QtQuick

Item {
    id: root

    signal logoutRequested()
    signal haltRequested()
    signal haltUpdateRequested()
    signal suspendRequested(int spdMethod)
    signal rebootRequested()
    signal rebootUpdateRequested()
    signal rebootRequested2(int opt)
    signal cancelRequested()
    signal lockScreenRequested()

    property var screenRect
    property var screenGeometry
    property int logoutType: 0

    readonly property string labelText: sdtype === 2 ? "Shutdown:" : sdtype === 1 ? "Restart:" : "Log out:"
    readonly property string questionText: sdtype === 2 ? "Are you sure you want to shut down?" : sdtype === 1 ? "Are you sure you want to restart?" : "Are you sure you want to log out?"

    function yesClicked() {
        if (sdtype === 2)
            root.haltRequested()
        else if (sdtype === 1)
            root.rebootRequested()
        else if (sdtype === 0)
            root.logoutRequested()
        else
            root.cancelRequested()
    }

    focus: true
    Keys.onEscapePressed: root.cancelRequested()
    Keys.onPressed: function(event) {
        if (event.key === Qt.Key_Y)
            root.yesClicked()
        else if (event.key === Qt.Key_N)
            root.cancelRequested()
    }

    Component.onCompleted: {
        root.forceActiveFocus()
        if (sdtype === 3)
            Qt.callLater(function() { root.logoutRequested() })
    }

    Image {
        anchors.fill: parent
        source: "file:///usr/share/wallpapers/wall_os2.jpg"
        fillMode: Image.PreserveAspectCrop
    }

    Rectangle {
        anchors.fill: parent
        color: "#000040"
        opacity: 0.08
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.cancelRequested()
    }

    Rectangle {
        width: 380
        height: 132
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: 4
        anchors.verticalCenterOffset: 120
        color: "black"
        opacity: 0.30
    }

    Rectangle {
        id: box
        width: 380
        height: 132
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 130
        color: "#c0c0c0"
        border.color: "black"
        border.width: 1

        MouseArea {
            anchors.fill: parent
        }

        Rectangle {
            id: titleBar
            height: 26
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#000080" }
                GradientStop { position: 1.0; color: "#1084d0" }
            }

            Text {
                text: "Wall OS"
                color: "white"
                font.pixelSize: 14
                font.bold: true
                anchors.left: parent.left
                anchors.leftMargin: 8
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        Text {
            text: root.questionText
            color: "black"
            font.pixelSize: 16
            font.bold: true
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: titleBar.bottom
            anchors.topMargin: 20
        }

        Row {
            spacing: 10
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 16

            Rectangle {
                width: 84
                height: 30
                color: yesMouse.containsMouse ? "#d4d0c8" : "#c0c0c0"
                border.color: "black"
                border.width: 1

                Text {
                    anchors.centerIn: parent
                    text: "Yes"
                    color: "black"
                    font.pixelSize: 14
                    font.bold: true
                }

                MouseArea {
                    id: yesMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: root.yesClicked()
                }
            }

            Rectangle {
                width: 84
                height: 30
                color: noMouse.containsMouse ? "#d4d0c8" : "#c0c0c0"
                border.color: "black"
                border.width: 1

                Text {
                    anchors.centerIn: parent
                    text: "No"
                    color: "black"
                    font.pixelSize: 14
                }

                MouseArea {
                    id: noMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: root.cancelRequested()
                }
            }
        }
    }
}
