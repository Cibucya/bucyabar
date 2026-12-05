import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.config
import qs.components
import qs.widgets
import qs.services

RowLayout {
	id: root

	spacing: 5
	implicitWidth: volumeIcon.implicitWidth + volumeBackground.implicitWidth + spacing
	implicitHeight: BarConf.barHeight

	MaterialIcon {
		id: volumeIcon

		readonly property bool isMuted: Audio.muted

		text: {
			if (isMuted || Audio.volume < 0.001) return "volume_off"
			if (Audio.volume < 0.5) return "volume_down"
			return "volume_up"
		}

		color: {
			if (isMuted || Audio.volume < 0.001) return Appearance.colours.mute
			return Appearance.text
		}

		Layout.alignment: Qt.AlignVCenter
		font.pointSize: Appearance.font.size.larger
	}

	Rectangle {
		id: volumeBackground
		Layout.fillWidth: true
		implicitWidth: BarConf.volumeBarWidth || 125
		implicitHeight: BarConf.volumeBarHeight || 4
		radius: height / 2
		color: Appearance.alpha(Appearance.text, 0.4)

		StyledRect {
			id: volumeStatus

			animate: true
			animWidthDuration: Appearance.anim.duration.longest

			implicitHeight: parent.implicitHeight
			color: "white"
			anchors {
				left: parent.left
				top: parent.top
				bottom: parent.bottom
			}

			implicitWidth: parent.width * (Audio.volume ?? 0)
			radius: height / 2
		}
	}
}
