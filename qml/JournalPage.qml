import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "components"

Page {
    id: root
    ColumnLayout {
        anchors.fill: parent; anchors.margins: 18; spacing: 14
        Label { text: appController.strings.journalTitle; font.pixelSize: 28; font.bold: true }
        SectionCard {
            Layout.fillWidth: true
            TextField { id: entryTitle; Layout.fillWidth: true; placeholderText: appController.strings.optionalTitle }
            TextArea { id: entryText; Layout.fillWidth: true; Layout.preferredHeight: 92; placeholderText: appController.strings.journalPrompt; wrapMode: TextEdit.Wrap }
            RowLayout {
                Layout.fillWidth: true
                Label { text: appController.strings.localJson; opacity: .55; font.pixelSize: 11; Layout.fillWidth: true; wrapMode: Text.WordWrap }
                Button { text: appController.strings.save; highlighted: true; enabled: entryText.text.trim().length > 0; onClicked: { if (appController.addJournalEntry(entryTitle.text, entryText.text, appController.dailyHexagram.id || "")) { entryTitle.clear(); entryText.clear() } } }
            }
        }
        Label { text: appController.journal.length ? appController.strings.previousEntries : appController.strings.emptyJournal; font.bold: true; opacity: .75 }
        ListView {
            Layout.fillWidth: true; Layout.fillHeight: true; clip: true; spacing: 10
            model: appController.journal
            delegate: ItemDelegate {
                required property var modelData
                required property int index
                width: ListView.view.width; height: Math.max(104, note.implicitHeight + 42)
                background: Rectangle { radius: 14; color: "#1c241f"; border.color: "#35463b" }
                contentItem: RowLayout {
                    ColumnLayout {
                        id: note; Layout.fillWidth: true
                        Label { text: modelData.title; font.pixelSize: 17; font.bold: true; Layout.fillWidth: true }
                        Label { text: new Date(modelData.createdAt).toLocaleString(Qt.locale(appController.language === "uk" ? "uk_UA" : "en_US"), Locale.ShortFormat); opacity: .5; font.pixelSize: 11 }
                        Label { text: modelData.text; wrapMode: Text.WordWrap; Layout.fillWidth: true; maximumLineCount: 4; elide: Text.ElideRight }
                    }
                    ToolButton { text: "×"; onClicked: appController.removeJournalEntry(index) }
                }
            }
        }
    }
}
