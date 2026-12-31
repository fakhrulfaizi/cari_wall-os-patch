import QtQuick

Item {
    id: root
    width: parent ? parent.width : 1920
    height: parent ? parent.height : 1080
    focus: true

    signal logoutRequested()
    signal haltRequested()
    signal rebootRequested()
    signal cancelRequested()
    signal lockScreenRequested()
    signal suspendRequested(int suspendType)

    property int logoutType: 0
    property var screenRect
    property bool showLogout: true
    property bool showReboot: true
    property bool showHalt: true
    property bool showSuspend: false
    property bool showHibernate: false
    property var availableButtons

    Component.onCompleted: console.log("Wall OS Logout.qml loaded")
    Keys.onEscapePressed: root.cancelRequested()

    Rectangle {
        anchors.fill: parent
        color: "#000080"
        opacity: 0.9
    }

    Rectangle {
        width: 440
        height: 220
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 120
        color: "#c0c0c0"
        border.color: "#ffffff"
        border.width: 2

        Rectangle {
            width: parent.width
            height: 28
            color: "#000080"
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

        Text {
            anchors.top: parent.top
            anchors.topMargin: 52
            anchors.horizontalCenter: parent.horizontalCenter
            text: "What do you want to do?"
            color: "black"
            font.pixelSize: 16
        }

        Row {
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 26
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10

            Rectangle {
                width: 92; height: 36; color: "#c0c0c0"; border.color: "black"; border.width: 1
                Text { anchors.centerIn: parent; text: "Log Out"; color: "black"; font.pixelSize: 13 }
                MouseArea { anchors.fill: parent; onClicked: root.logoutRequested() }
            }
            Rectangle {
                width: 92; height: 36; color: "#c0c0c0"; border.color: "black"; border.width: 1
                Text { anchors.centerIn: parent; text: "Restart"; color: "black"; font.pixelSize: 13 }
                MouseArea { anchors.fill: parent; onClicked: root.rebootRequested() }
            }
            Rectangle {
                width: 92; height: 36; color: "#c0c0c0"; border.color: "black"; border.width: 1
                Text { anchors.centerIn: parent; text: "Shut Down"; color: "black"; font.pixelSize: 13 }
                MouseArea { anchors.fill: parent; onClicked: root.haltRequested() }
            }
            Rectangle {
                width: 92; height: 36; color: "#c0c0c0"; border.color: "black"; border.width: 1
                Text { anchors.centerIn: parent; text: "Cancel"; color: "black"; font.pixelSize: 13 }
                MouseArea { anchors.fill: parent; onClicked: root.cancelRequested() }
            }
        }
    }
}
