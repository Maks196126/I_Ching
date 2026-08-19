import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "components"

Flickable {
    contentWidth: width; contentHeight: about.implicitHeight + 48; clip: true
    ColumnLayout {
        id: about; width: Math.min(parent.width - 32, 760); anchors.horizontalCenter: parent.horizontalCenter; y: 24; spacing: 16
        Label { text: appController.strings.aboutTitle; font.pixelSize: 28; font.bold: true }
        SectionCard {
            Layout.fillWidth: true
            Label { text: appController.strings.idea; font.pixelSize: 20; font.bold: true }
            Label { text: appController.strings.ideaBody; wrapMode: Text.WordWrap; Layout.fillWidth: true; opacity: .8 }
        }
        SectionCard {
            Layout.fillWidth: true
            Label { text: appController.strings.howToUse; font.pixelSize: 20; font.bold: true }
            Label { text: appController.strings.howToUseBody; wrapMode: Text.WordWrap; Layout.fillWidth: true; opacity: .8 }
        }
        SectionCard {
            Layout.fillWidth: true
            Label { text: appController.strings.important; font.pixelSize: 20; font.bold: true; color: Material.accent }
            Label { text: appController.strings.importantBody; wrapMode: Text.WordWrap; Layout.fillWidth: true; opacity: .8 }
        }
        Label { text: "InnerWay 0.2.0 · Qt 6 / QML · JSON · UA/EN"; opacity: .5; Layout.alignment: Qt.AlignHCenter }
    }
    ScrollBar.vertical: ScrollBar {}
}
