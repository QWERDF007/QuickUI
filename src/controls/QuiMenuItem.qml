import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Controls.impl
import QtQuick.Templates as T

import quickui

T.MenuItem {
    property Component iconDelegate : com_icon
    property int iconSpacing: 5
    property int iconSource: (subMenu && subMenu.iconSource !== undefined) ? subMenu.iconSource : 0
    property int iconSize: 16
    property color disabledColor: "#6E6E6E"
    property color textColor: QuiColor.FontPrimary
    property color normalColor: menu && menu.itemNormalColor !== undefined ? menu.itemNormalColor : QuiColor.Background
    property color hoverColor: menu && menu.itemHoverColor !== undefined ? menu.itemHoverColor : QuiColor.Hovered
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)

    padding: 6
    spacing: 6
    icon.width: 24
    icon.height: 24
    icon.color: control.palette.windowText
    height: visible ? implicitHeight : 0
    font: QuiFont.Body
    Component{
        id:com_icon
        QuiTextIcon{
            id:content_icon
            iconSize: control.iconSize
            iconSource:control.iconSource
            iconColor: enabled ? QuiColor.FontPrimary : disabledColor
        }
    }
    contentItem: Item{
        implicitWidth: contentRow.implicitWidth + contentRow.anchors.leftMargin + contentRow.anchors.rightMargin
        implicitHeight: contentRow.implicitHeight
        Row{
            id: contentRow
            spacing: control.iconSpacing
            readonly property real arrowPadding: control.subMenu && control.arrow ? control.arrow.width + control.spacing : 0
            readonly property real indicatorPadding: control.checkable && control.indicator ? control.indicator.width + control.spacing : 0
            anchors{
                verticalCenter: parent.verticalCenter
                left: parent.left
                leftMargin: (!control.mirrored ? indicatorPadding : arrowPadding)+5
                right: parent.right
                rightMargin: (control.mirrored ? indicatorPadding : arrowPadding)+5
            }
            QuiLoader{
                id:loader_icon
                sourceComponent: iconDelegate
                anchors.verticalCenter: parent.verticalCenter
                visible: status === Loader.Ready && (iconDelegate !== com_icon || control.iconSource > 0)
            }
            QuiText {
                id:content_text
                text: control.text
                font: control.font
                color: enabled ? control.textColor : disabledColor
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }
    indicator: QuiTextIcon {
        x: control.mirrored ? control.width - width - control.rightPadding : control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2
        visible: control.checked
        iconSource: QuiFontIcon.CheckMark
    }
    arrow: QuiTextIcon {
        x: control.mirrored ? control.leftPadding : control.width - width - control.rightPadding
        y: control.topPadding + (control.availableHeight - height) / 2
        visible: control.subMenu
        iconSource: QuiFontIcon.ChevronRightMed
    }
    background: Item {
        implicitWidth: 150
        implicitHeight: 40
        x: 1
        y: 1
        width: control.width - 2
        height: control.height - 2
        Rectangle{
            anchors.fill: parent
            anchors.margins: 3
            radius: 4
            color: control.highlighted ? control.hoverColor : control.normalColor
        }
    }
}
