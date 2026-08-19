import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "components"

Page {
    id: root
    property var selected: ({})
    function filtered() {
        const q = search.text.toLowerCase().trim()
        return appController.hexagrams.filter(function(h) {
            return !q || h.name.toLowerCase().includes(q) || h.pinyin.toLowerCase().includes(q) || String(h.number).includes(q)
        })
    }
    Connections {
        target: appController
        function onLanguageChanged() { details.close(); root.selected = ({}) }
    }
    ColumnLayout {
        anchors.fill: parent; anchors.margins: 18; spacing: 12
        Label { text: appController.strings.bookChanges; font.pixelSize: 28; font.bold: true }
        TextField { id: search; Layout.fillWidth: true; placeholderText: appController.strings.searchHint }
        ListView {
            Layout.fillWidth: true; Layout.fillHeight: true; clip: true
            spacing: 8; model: root.filtered()
            delegate: ItemDelegate {
                required property var modelData
                width: ListView.view.width; height: 112
                background: Rectangle { radius: 14; color: parent.hovered ? "#29352d" : "#1c241f"; border.color: "#35463b" }
                contentItem: RowLayout {
                    spacing: 16
                    HexagramMark { lines: modelData.lines; scale: .7; Layout.preferredWidth: 88 }
                    ColumnLayout {
                        Layout.fillWidth: true; spacing: 4
                        Label { text: modelData.number + ". " + modelData.name + " · " + modelData.hanzi; font.pixelSize: 18; font.bold: true; elide: Text.ElideRight; Layout.fillWidth: true }
                        Label { text: modelData.pinyin + " — " + modelData.image; opacity: .7; elide: Text.ElideRight; Layout.fillWidth: true }
                        Label { text: modelData.keywords.join(" • "); color: Material.accent; elide: Text.ElideRight; Layout.fillWidth: true }
                    }
                    Label { text: "›"; font.pixelSize: 28; opacity: .5 }
                }
                onClicked: { root.selected = modelData; details.open() }
            }
        }
    }
    Dialog {
        id: details; modal: true; anchors.centerIn: parent
        width: Math.min(620, root.width - 32); height: Math.min(620, root.height - 32)
        title: root.selected.number + ". " + (root.selected.name || "")
        standardButtons: Dialog.Close
        contentItem: Flickable {
            contentWidth: width; contentHeight: detailColumn.implicitHeight; clip: true
            ColumnLayout {
                id: detailColumn; width: parent.width; spacing: 14
                HexagramMark { lines: root.selected.lines || "111111"; Layout.alignment: Qt.AlignHCenter }
                Label { text: (root.selected.hanzi || "") + " · " + (root.selected.pinyin || ""); font.pixelSize: 20; color: Material.accent; Layout.alignment: Qt.AlignHCenter }
                Label { text: root.selected.judgement || ""; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 17 }
                Label { text: appController.strings.image; font.bold: true }
                Label { text: root.selected.image || ""; wrapMode: Text.WordWrap; Layout.fillWidth: true; opacity: .8 }
                Label { text: appController.strings.reflectionQuestion; font.bold: true }
                Label { text: root.selected.reflection || ""; wrapMode: Text.WordWrap; Layout.fillWidth: true; opacity: .8 }
                Button { text: appController.isFavorite(root.selected.id || "") ? appController.strings.inFavorites : appController.strings.addFavorite; onClicked: { appController.toggleFavorite(root.selected.id); text = appController.isFavorite(root.selected.id) ? appController.strings.inFavorites : appController.strings.addFavorite } }
            }
            ScrollBar.vertical: ScrollBar {}
        }
    }
}
