import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "components"

Flickable {
    id: root
    signal openChanges()
    signal openPractices()
    contentWidth: width
    contentHeight: content.implicitHeight + 48
    clip: true

    ColumnLayout {
        id: content
        width: Math.min(root.width - 32, 900)
        anchors.horizontalCenter: parent.horizontalCenter
        y: 24; spacing: 18

        Label { text: appController.strings.heroTitle; font.pixelSize: root.width < 600 ? 26 : 38; font.bold: true; wrapMode: Text.WordWrap; Layout.fillWidth: true }
        Label { text: appController.strings.heroBody; opacity: .75; font.pixelSize: 16; wrapMode: Text.WordWrap; Layout.fillWidth: true }

        SectionCard {
            Layout.fillWidth: true
            Label { text: appController.strings.imageOfDay; opacity: .7; font.bold: true }
            RowLayout {
                Layout.fillWidth: true; spacing: 22
                HexagramMark { lines: appController.dailyHexagram.lines || "101010"; Layout.preferredWidth: 120 }
                ColumnLayout {
                    Layout.fillWidth: true
                    Label { text: appController.dailyHexagram.name || appController.strings.openQuestion; font.pixelSize: 22; font.bold: true; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                    Label { text: appController.dailyHexagram.judgement || appController.strings.hexagramHint; opacity: .78; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                    Button { text: appController.strings.drawHexagram; highlighted: true; onClicked: appController.drawHexagram() }
                }
            }
        }

        GridLayout {
            columns: root.width < 680 ? 1 : 2
            columnSpacing: 18; rowSpacing: 18; Layout.fillWidth: true
            SectionCard {
                Layout.fillWidth: true
                Label { text: appController.strings.bookChanges; font.pixelSize: 20; font.bold: true }
                Label { text: appController.strings.bookChangesBody; wrapMode: Text.WordWrap; Layout.fillWidth: true; opacity: .75 }
                Button { text: appController.strings.viewHexagrams; onClicked: root.openChanges() }
            }
            SectionCard {
                Layout.fillWidth: true
                Label { text: appController.strings.innerHarmony; font.pixelSize: 20; font.bold: true }
                Label { text: appController.strings.innerHarmonyBody; wrapMode: Text.WordWrap; Layout.fillWidth: true; opacity: .75 }
                Button { text: appController.strings.choosePractice; onClicked: root.openPractices() }
            }
        }
        Label { text: appController.strings.medicalShort; opacity: .55; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }
    }
    ScrollBar.vertical: ScrollBar {}
}
