import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    function openAbout() {
    }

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
            onClicked: {
                openAbout()
            }
        }
    }
}
