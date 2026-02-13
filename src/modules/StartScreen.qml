import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id : startScreen

    ColumnLayout {
        ColumnLayout {
            Text {
                text : qsTr("Hello World From QML!")
                color : "white"
                font.pixelSize : 60
                Layout.alignment: Qt.AlignVCenter && Qt.AlignHCenter 
            }

            Image {
                source : "qrc:/assets/app-icon.png"
                Layout.alignment: Qt.AlignVCenter && Qt.AlignHCenter
            }
        }

        Button {
            AboutPopup { 
                id : aboutPopup
                visible : true
            }
            text : qsTr("About")
            Layout.alignment : Qt.AlignVCenter && Qt.AlignHCenter
            onClicked : { 
                aboutPopup.visible = true
            }
        }
    }
}