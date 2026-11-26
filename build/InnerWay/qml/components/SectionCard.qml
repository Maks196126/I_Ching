import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Pane {
    id: root
    default property alias content: body.data
    padding: 20
    Material.elevation: 1
    background: Rectangle {
        radius: 18
        color: root.Material.theme === Material.Dark ? "#202822" : "#fffdf7"
        border.color: root.Material.theme === Material.Dark ? "#35463b" : "#e5dfcf"
    }
    contentItem: ColumnLayout { id: body; spacing: 12 }
}
