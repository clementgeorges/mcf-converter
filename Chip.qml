import QtQuick
import qs.Commons

// Themed button, square like the rest of the Omarchy shell.
//  selected – accent fill (active tab / toggle)
//  primary  – foreground fill (main action: Start, Save)
//  danger   – urgent fill (confirm a destructive action)
//  flat     – no border until hovered (header icon buttons)
Rectangle {
  id: chip
  property var theme
  property string text: ""
  property bool selected: false
  property bool primary: false
  property bool danger: false
  property bool flat: false
  property bool wide: false
  property bool large: primary      // button size, independent of fill style
  property bool icon: false
  property bool bold: large
  property real padX: wide ? 14 : 8
  property real padY: large ? 6 : 4
  property real fontSize: icon ? theme.body + 2 : (large ? theme.body : theme.small)
  readonly property bool hovered: mouse.containsMouse
  signal clicked()

  readonly property color fillColor: danger ? theme.urgent
    : selected ? theme.accent
    : primary ? theme.fg
    : (mouse.containsMouse ? theme.hover : "transparent")
  readonly property color inkColor: (danger || selected || primary) ? theme.bg : theme.fg

  implicitWidth: label.implicitWidth + padX * 2
  implicitHeight: label.implicitHeight + padY * 2
  radius: 0
  opacity: enabled ? 1 : 0.4
  color: fillColor
  border.width: 1
  border.color: danger ? theme.urgent
    : selected ? theme.accent
    : primary ? theme.fg
    : flat ? (mouse.containsMouse ? theme.line : "transparent")
    : theme.line
  scale: mouse.pressed ? 0.97 : 1

  Behavior on color { ColorAnimation { duration: Style.duration(140) } }
  Behavior on scale { NumberAnimation { duration: Style.duration(120); easing.type: Easing.OutCubic } }

  Text {
    id: label
    anchors.centerIn: parent
    textFormat: Text.PlainText
    text: chip.text
    color: chip.inkColor
    font.family: chip.theme.font
    font.pixelSize: chip.fontSize
    font.bold: chip.bold
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: chip.clicked()
  }
}
