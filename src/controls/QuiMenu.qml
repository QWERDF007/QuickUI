import QtQuick
import QtQuick.Controls
import QtQuick.Controls.impl
import QtQuick.Templates as T

import quickui

T.Menu {
    property bool animationEnabled: true
    property int iconSource: 0
    property color backgroundColor: QuiColor.Background
    property color itemNormalColor: backgroundColor
    property color itemHoverColor: QuiColor.Hovered
    id: control
    contentWidth: {
        let widest = 0
        for (let index = 0; index < count; ++index)
            widest = Math.max(widest, itemAt(index).implicitWidth)
        return widest
    }
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)
    margins: 0
    overlap: 1
    spacing: 0
    delegate: QuiMenuItem {
        normalColor: control.itemNormalColor
        hoverColor: control.itemHoverColor
    }
    enter: Transition {
        NumberAnimation {
            property: "opacity"
            from:0
            to:1
            duration: control.animationEnabled ? 83 : 0
        }
    }
    exit:Transition {
        NumberAnimation {
            property: "opacity"
            from:1
            to:0
            duration: control.animationEnabled ? 83 : 0
        }
    }

    contentItem: ListView {
        id: view
        implicitHeight: contentHeight
        model: control.contentModel
        // spacing: 0
        interactive: Window.window
                     ? contentHeight + control.topPadding + control.bottomPadding > Window.window.height
                     : false
        clip: true
        currentIndex: control.currentIndex
        ScrollBar.vertical: QuiScrollBar{}
    }
    background: Rectangle {
        implicitWidth: 150
        implicitHeight: 40
        color: control.backgroundColor
        // border.color: "black"
        // border.width: 1
        radius: 5
        QuiShadow {
            color: "black"
        }
    }
    T.Overlay.modal: Rectangle {
        color: Utils.withOpacity(control.palette.shadow, 0.5)
    }
    T.Overlay.modeless: Rectangle {
        color: Utils.withOpacity(control.palette.shadow, 0.12)
    }
}
