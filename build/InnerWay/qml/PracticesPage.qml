import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "components"

Page {
    id: root
    property string category: appController.strings.catAll
    property var selected: ({})
    function filtered() { return appController.practices.filter(function(p) { return category === appController.strings.catAll || p.category === category }) }
    Connections {
        target: appController
        function onLanguageChanged() { practiceDialog.close(); root.selected = ({}); root.category = appController.strings.catAll }
    }
    ColumnLayout {
        anchors.fill: parent; anchors.margins: 18; spacing: 12
        Label { text: appController.strings.practicesTitle; font.pixelSize: 28; font.bold: true }
        Label { text: appController.strings.practicesIntro; opacity: .7; wrapMode: Text.WordWrap; Layout.fillWidth: true }
        ComboBox { model: [appController.strings.catAll, appController.strings.catBreathing, appController.strings.catMindfulness, appController.strings.catMovement, appController.strings.catDailyRhythm]; onCurrentTextChanged: root.category = currentText }
        GridView {
            Layout.fillWidth: true; Layout.fillHeight: true; clip: true
            cellWidth: width < 720 ? width : width / 2
            cellHeight: 190; model: root.filtered()
            delegate: Item {
                required property var modelData
                width: GridView.view.cellWidth; height: GridView.view.cellHeight
                SectionCard {
                    anchors.fill: parent; anchors.margins: 6
                    Label { text: modelData.category + " · " + modelData.durationMin + appController.strings.minutesShort; color: Material.accent; font.pixelSize: 12 }
                    Label { text: modelData.title; font.pixelSize: 19; font.bold: true; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                    Label { text: modelData.summary; opacity: .72; wrapMode: Text.WordWrap; Layout.fillWidth: true; Layout.fillHeight: true }
                    Button { text: appController.strings.start; onClicked: { root.selected = modelData; practiceDialog.open() } }
                }
            }
        }
    }
    Dialog {
        id: practiceDialog; modal: true; anchors.centerIn: parent
        width: Math.min(620, root.width - 32); height: Math.min(650, root.height - 32)
        title: root.selected.title || ""; standardButtons: Dialog.Close
        contentItem: Flickable {
            contentWidth: width; contentHeight: steps.implicitHeight; clip: true
            ColumnLayout {
                id: steps; width: parent.width; spacing: 14
                Label { text: (root.selected.durationMin || "") + appController.strings.minutesDot + (root.selected.category || ""); color: Material.accent }
                Repeater {
                    model: root.selected.steps || []
                    RowLayout {
                        required property string modelData
                        required property int index
                        Layout.fillWidth: true; spacing: 12
                        Rectangle { width: 28; height: 28; radius: 14; color: Material.accent; Label { anchors.centerIn: parent; text: index + 1; color: "#172019"; font.bold: true } }
                        Label { text: modelData; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                    }
                }
                Rectangle { Layout.fillWidth: true; height: 1; color: "#35463b" }
                Label { text: appController.strings.practiceWarning; wrapMode: Text.WordWrap; Layout.fillWidth: true; opacity: .6; font.pixelSize: 12 }
            }
            ScrollBar.vertical: ScrollBar {}
        }
    }
}
