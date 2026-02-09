
ColumnLayout {
    ColumnLayout {
        anchors.fill: parent
        spacing: 20

        Text {
            text : qsTr("Hello World From QML!")
            color : "white"
            font.pixelSize : 60
            Layout.alignment: Qt.AlignVCenter
        }

        Image {
            source : "qrc:/assets/app-icon.png"
            Layout.alignment: Qt.AlignVCenter
        }
    }

    Button {
        text : qsTr("About")
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        size : 90
        onClicked: {
            openAbout()
        }
    }
}

Item {
    function openAbout() {
        Qt.showMessageDialog("About Hello World QML Version 0.0.1~proto", "TBD")
    }
}