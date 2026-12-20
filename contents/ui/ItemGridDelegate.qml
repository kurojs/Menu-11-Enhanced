/*
    SPDX-FileCopyrightText: 2015 Eike Hein <hein@kde.org>

    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick

import org.kde.plasma.components 3.0 as PlasmaComponents3
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import QtQuick.Layouts 1.1
import "code/tools.js" as Tools

Item {
    id: item

    width: GridView.view.cellWidth
    height: GridView.view.cellHeight

    enabled: !model.disabled

    property int iconSize
    property bool showLabel: true

    property int itemIndex: model.index
    property string favoriteId: model.favoriteId !== undefined ? model.favoriteId : ""
    property url url: model.url !== undefined ? model.url : ""
    property variant icon: model.decoration !== undefined ? model.decoration : ""
    property var m: model
    property bool hasActionList: ((model.favoriteId !== null)
                                  || (("hasActionList" in model) && (model.hasActionList === true)))

    property int itemColumns
    property bool handleTriggerManually: false
    Accessible.role: Accessible.MenuItem
    Accessible.name: model.display

    function openActionMenu(x, y) {
        var actionList = [];
        if (hasActionList && model.actionList !== undefined) {
            actionList = model.actionList;
        }
        Tools.fillActionMenu(i18n, actionMenu, actionList, GridView.view.model.favoritesModel, model.favoriteId);
        actionMenu.visualParent = item;
        actionMenu.open(x, y);
    }

    function actionTriggered(actionId, actionArgument) {
        var close = (Tools.triggerAction(GridView.view.model, model.index, actionId, actionArgument) === true);

        if (close) {
            root.toggle();
        }
    }
    WheelHandler {
        acceptedDevices: PointerDevice.Mouse
        onWheel: {
            if (typeof scrollFlickable !== "undefined" && scrollFlickable) {
                scrollFlickable.contentY -= wheel.angleDelta.y
            }
        }
    }
    Column {
        id: content

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        spacing: Kirigami.Units.smallSpacing

        Kirigami.Icon {
            id: icon
            anchors.horizontalCenter: parent.horizontalCenter

            width: iconSize
            height: width

            animated: false

            source: model.decoration
        }

        PlasmaComponents3.Label {
            id: label

            anchors.horizontalCenter: parent.horizontalCenter
            visible: item.showLabel
            width: Math.min(implicitWidth, item.width - Kirigami.Units.largeSpacing * 2)

            horizontalAlignment: Text.AlignHCenter

            maximumLineCount: 1
            elide: Text.ElideRight

            color: Kirigami.Theme.textColor

            font.pointSize: Kirigami.Theme.defaultFont.pointSize
            text: ("name" in model ? model.name : model.display)
            textFormat: Text.PlainText
        }
    }


    PlasmaCore.ToolTipArea {
        id: toolTip

        property string text: model.display

        anchors.fill: parent
        active: root.visible && label.truncated
        mainItem: toolTipDelegate

        onContainsMouseChanged: item.GridView.view.itemContainsMouseChanged(containsMouse)
    }

    Keys.onPressed: event => {
                        if (event.key === Qt.Key_Menu && hasActionList) {
                            event.accepted = true;
                            openActionMenu(item);
                        } else if ((event.key === Qt.Key_Enter || event.key === Qt.Key_Return)) {
                            event.accepted = true;

                            if (!handleTriggerManually && "trigger" in GridView.view.model) {
                                GridView.view.model.trigger(index, "", null);
                                root.toggle();
                            }

                            itemGrid.itemActivated(index, "", null);
                        }
                    }
}
