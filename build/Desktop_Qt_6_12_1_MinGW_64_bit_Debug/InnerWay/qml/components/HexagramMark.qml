import QtQuick

Item {
    id: root
    property string lines: "111111"
    property color lineColor: "#d7a847"
    implicitWidth: 112
    implicitHeight: 94

    Column {
        anchors.centerIn: parent
        spacing: 7
        Repeater {
            model: 6
            Item {
                required property int index
                width: 104; height: 9
                property bool solid: root.lines.length > index && root.lines[root.lines.length - 1 - index] === "1"
                Rectangle { x: 0; width: parent.solid ? 104 : 43; height: 9; radius: 2; color: root.lineColor }
                Rectangle { x: 61; width: 43; height: 9; radius: 2; color: root.lineColor; visible: !parent.solid }
            }
        }
    }
}
