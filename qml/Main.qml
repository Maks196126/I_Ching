import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import InnerWay

ApplicationWindow {
    id: window
    width: 1100; height: 760
    minimumWidth: 360; minimumHeight: 600
    visible: true
    title: appController.strings.appTitle
    Material.theme: Material.Dark
    Material.primary: "#1f3428"
    Material.accent: "#d7a847"
    color: "#121713"
    property int pageIndex: 0

    header: ToolBar {
        height: 62
        RowLayout {
            anchors.fill: parent; anchors.leftMargin: 18; anchors.rightMargin: 18
            Label { text: "☯"; font.pixelSize: 30; color: Material.accent }
            ColumnLayout {
                spacing: 0; Layout.fillWidth: true
                Label { text: appController.strings.appTitle; font.pixelSize: 19; font.bold: true }
                Label { text: appController.strings.tagline; opacity: .65; font.pixelSize: 11 }
            }
            ComboBox { model: ["UA", "EN"]; currentIndex: appController.language === "uk" ? 0 : 1; onActivated: { appController.setLanguage(currentIndex === 0 ? "uk" : "en"); currentIndex = Qt.binding(function() { return appController.language === "uk" ? 0 : 1 }) } }
            ToolButton { text: window.Material.theme === Material.Dark ? "☀" : "☾"; onClicked: window.Material.theme = window.Material.theme === Material.Dark ? Material.Light : Material.Dark }
        }
    }

    StackLayout {
        anchors.fill: parent
        currentIndex: window.pageIndex
        HomePage { onOpenChanges: window.pageIndex = 1; onOpenPractices: window.pageIndex = 2 }
        ChangesPage {}
        PracticesPage {}
        JournalPage {}
        AboutPage {}
    }

    footer: TabBar {
        id: navigation
        currentIndex: window.pageIndex
        onCurrentIndexChanged: window.pageIndex = currentIndex
        TabButton { text: appController.strings.navHome }
        TabButton { text: appController.strings.navChanges }
        TabButton { text: appController.strings.navPractices }
        TabButton { text: appController.strings.navJournal }
        TabButton { text: appController.strings.navAbout }
    }

    Popup {
        id: errorPopup
        property string message: ""
        x: (parent.width - width) / 2; y: parent.height - height - 80
        width: Math.min(440, parent.width - 32); padding: 16
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
        contentItem: Label { text: errorPopup.message; wrapMode: Text.WordWrap; color: "#ffb4ab" }
    }
    Connections { target: appController; function onStorageError(message) { errorPopup.message = message; errorPopup.open() } }
}
