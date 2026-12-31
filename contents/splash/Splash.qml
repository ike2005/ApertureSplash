/*
    SPDX-FileCopyrightText: 2014 Marco Martin <mart@kde.org>
    SPDX-FileCopyrightText: 2026 ike2005 <headers_down_1w@icloud.com>

    SPDX-License-Identifier: GPL-2.0-or-later

    Modified by ike2005 on 21-12-2026 from KDE's Breeze splash screen: (https://invent.kde.org/plasma/plasma-workspace/-/blob/master/lookandfeel/org.kde.breeze/contents/splash/Splash.qml)
*/

import QtQuick
import org.kde.kirigami as Kirigami

Rectangle {
    id: root
    color: "black"

    property int stage

    onStageChanged: {
        if (stage == 2) {
            introAnimation.running = true;
        } else if (stage == 5) {
            introAnimation.target = busyIndicator;
            introAnimation.from = 1;
            introAnimation.to = 0;
            introAnimation.running = true;
        }
    }

    Item {
        id: content
        anchors.fill: parent
        opacity: 0

        Image {
            id: logo
            //match SDDM/lockscreen avatar positioning
            readonly property real size: Kirigami.Units.gridUnit * 8

            anchors.centerIn: parent

            asynchronous: true
            source: "images/Aperture_nologo.png"

            // Size times 4
            sourceSize.width: size*4
            sourceSize.height: size*4
        }

        // TODO: port to PlasmaComponents3.BusyIndicator
        Image {
            id: busyIndicator
            //in the middle of the remaining space
            // y: parent.height - (parent.height - logo.y) / 2 - height/2
            y: logo.y+20
            x: logo.x-20
            // anchors.horizontalCenter: parent.horizontalCenter
            asynchronous: true
            source: "images/Aperture_onlylogo.png"
            sourceSize.height: Kirigami.Units.gridUnit * 7
            sourceSize.width: Kirigami.Units.gridUnit * 7 /*2 to 7*/
            RotationAnimator on rotation {
                id: rotationAnimator
                from: 0
                to: 360
                // Not using a standard duration value because we don't want the
                // animation to spin faster or slower based on the user's animation
                // scaling preferences; it doesn't make sense in this context
                duration: 2000
                loops: Animation.Infinite
                // Don't want it to animate at all if the user has disabled animations
                running: Kirigami.Units.longDuration > 1
            }
        }
        Row {
            spacing: Kirigami.Units.largeSpacing
            anchors {
                bottom: parent.bottom
                right: parent.right
                margins: Kirigami.Units.gridUnit
            }
            // Text {
            //     color: "#eff0f1"
            //     anchors.verticalCenter: parent.verticalCenter
            //     text: i18ndc("plasma_lookandfeel_org.kde.lookandfeel", "This is the first text the user sees while starting in the splash screen, should be translated as something short, is a form that can be seen on a product. Plasma is the project name so shouldn't be translated.", "Plasma 30th Anniversary Edition by KDE")
            //     Accessible.name: text
            //     Accessible.role: Accessible.StaticText
            //     textFormat: Text.PlainText
            // }
            // Image {
            //     asynchronous: true
            //     source: "images/kde.svgz"
            //     sourceSize.height: Kirigami.Units.gridUnit * 2
            //     sourceSize.width: Kirigami.Units.gridUnit * 2
            // }
        }
    }

    OpacityAnimator {
        id: introAnimation
        running: false
        target: content
        from: 0
        to: 1
        duration: Kirigami.Units.veryLongDuration * 2
        easing.type: Easing.InOutQuad
    }
}
