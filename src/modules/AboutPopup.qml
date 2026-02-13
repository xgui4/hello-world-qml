import QtQuick
import QtQuick.Layouts
import QtQuick.Window

Item {
    Window {
        color : "black"
        width : 100
        height : 100
        id : aboutPopup 

        ColumnLayout {
            Text {
                color : "white"
                text : "About Hello World QML"
                Layout.alignment: Qt.AlignVCenter && Qt.AlignHCenter 
            }

            Text {
                color : "white"
                text : "Version : 0.0.1~proto"
                Layout.alignment: Qt.AlignVCenter && Qt.AlignHCenter 
            }

            Text {
                color : "white"
                text : "By Xgui4"
                Layout.alignment: Qt.AlignVCenter && Qt.AlignHCenter 
            }
        }
    }
}
