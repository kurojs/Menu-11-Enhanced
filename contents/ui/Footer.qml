import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import QtCore

import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.extras as PlasmaExtras

import org.kde.plasma.private.kicker 0.1 as Kicker
import org.kde.coreaddons 1.0 as KCoreAddons
import org.kde.plasma.private.shell

import org.kde.kwindowsystem
import org.kde.kquickcontrolsaddons

import org.kde.plasma.components as PlasmaComponents3


import org.kde.kirigami as Kirigami
import org.kde.plasma.private.sessions

RowLayout{

    spacing: Kirigami.Units.smallSpacing

    KCoreAddons.KUser {   id: kuser  }
    Logic {   id: logic }

    SessionManagement {
        id: sessionManager
    }

    RowLayout{
        visible: Plasmoid.configuration.showUserAvatar || Plasmoid.configuration.showUserName
        Image {
            id: iconUser
            source: {
                var faceUrl = kuser.faceIconUrl.toString()
                if (faceUrl !== "") {
                    return faceUrl
                }
                return "file:///usr/share/icons/breeze/apps/48/kuser.svg"
            }
            cache: false
            visible: Plasmoid.configuration.showUserAvatar && source !== ""
            sourceSize.height: 24
            sourceSize.width: 24
            fillMode: Image.PreserveAspectFit
            Layout.alignment: Qt.AlignVCenter
            layer.enabled: true
            
            MouseArea {
                cursorShape: Qt.PointingHandCursor
                anchors.fill: parent
                onClicked: logic.runCommand("systemsettings kcm_users")
            }
        }

        PlasmaComponents3.Label {
            visible: Plasmoid.configuration.showUserName && text.length > 0
            wrapMode: Text.NoWrap
            color: Kirigami.Theme.textColor
            font.weight: Font.DemiBold
            elide: Text.ElideRight
            Layout.alignment: Qt.AlignVCenter
            text: qsTr(kuser.fullName)

            MouseArea {
                cursorShape: Qt.PointingHandCursor
                anchors.fill: parent
                onClicked: logic.runCommand("systemsettings kcm_users")
            }
        }   
    }


    PlasmaComponents3.ToolButton {
        visible: Plasmoid.configuration.footerShowHome
        icon.width: 24
        icon.height: 24
        icon.name:  "user-home"
        
        PlasmaComponents3.ToolTip.delay: 1000
        PlasmaComponents3.ToolTip.timeout: 1000
        PlasmaComponents3.ToolTip.visible: hovered
        PlasmaComponents3.ToolTip.text: i18n("User Home")
        
        onClicked: logic.openUrl(StandardPaths.writableLocation(StandardPaths.HomeLocation).toString())
    }

    PlasmaComponents3.ToolButton {
        visible: Plasmoid.configuration.footerShowSettings
        icon.width: 24
        icon.height: 24
        icon.name:  "configure"
        PlasmaComponents3.ToolTip.delay: 1000
        PlasmaComponents3.ToolTip.timeout: 1000
        PlasmaComponents3.ToolTip.visible: hovered
        PlasmaComponents3.ToolTip.text: i18n("System Preferences")
        
        onClicked: logic.runCommand("systemsettings")
    }

    Item{
        Layout.fillWidth: true
    }

    PlasmaComponents3.ToolButton {
        icon.width: 24
        icon.height: 24
        icon.name: "system-lock-screen"
        
        PlasmaComponents3.ToolTip.delay: 1000
        PlasmaComponents3.ToolTip.timeout: 1000
        PlasmaComponents3.ToolTip.visible: hovered
        PlasmaComponents3.ToolTip.text: i18n("Logout")
        visible: Plasmoid.configuration.footerShowLogout && sessionManager.canLock
        
        onClicked: sessionManager.requestLogout()
    }
    
    PlasmaComponents3.ToolButton {
        visible: Plasmoid.configuration.footerShowSleep
        icon.width: 24
        icon.height: 24
        icon.name:  "system-suspend"
        PlasmaComponents3.ToolTip.delay: 1000
        PlasmaComponents3.ToolTip.timeout: 1000
        PlasmaComponents3.ToolTip.visible: hovered
        PlasmaComponents3.ToolTip.text: i18n("Sleep")
        
        onClicked: sessionManager.suspend()
    }

    PlasmaComponents3.ToolButton {
        visible: Plasmoid.configuration.footerShowReboot
        icon.width: 24
        icon.height: 24
        icon.name:  "system-reboot"
        PlasmaComponents3.ToolTip.delay: 1000
        PlasmaComponents3.ToolTip.timeout: 1000
        PlasmaComponents3.ToolTip.visible: hovered
        PlasmaComponents3.ToolTip.text: i18n("Restart")
        
        onClicked: sessionManager.requestReboot()
    }
    
    PlasmaComponents3.ToolButton {
        visible: Plasmoid.configuration.footerShowShutdown
        icon.width: 24
        icon.height: 24
        icon.name:  "system-shutdown"
        PlasmaComponents3.ToolTip.delay: 1000
        PlasmaComponents3.ToolTip.timeout: 1000
        PlasmaComponents3.ToolTip.visible: hovered
        PlasmaComponents3.ToolTip.text: i18n("Shutdown")
        
        onClicked: sessionManager.requestShutdown()
    }
}
