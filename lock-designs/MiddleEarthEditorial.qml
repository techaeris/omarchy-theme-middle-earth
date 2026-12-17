// Middle Earth Editorial lockscreen design for Omarchy Lockscreen Explorer.
// Asymmetric bottom-left editorial layout paired with the palette and classical
// serif typography of ~/.config/omarchy/themes/middle-earth/.
// Edit here or with:
//   omarchy-shell lock editDesign my-middleeartheditorial
import QtQuick
import QtQuick.Effects
import Quickshell
import qs.Commons
import "../plugins/io.github.sirjul1337.lock-explorer/designs"

DesignBase {
  id: lock
  inputItem: field.input
  chromeRadius: 24

  readonly property int margin: Math.round(Math.min(width, height) * 0.09)
  readonly property int fieldWidth: 300

  // Middle Earth visual palette
  readonly property color slateFill: "#151b1a"
  readonly property color slateGlass: Qt.rgba(21 / 255, 27 / 255, 26 / 255, 0.84)
  readonly property color shadowInk: Qt.rgba(10 / 255, 14 / 255, 13 / 255, 0.92)
  readonly property color lorienGold: "#c8a261"
  readonly property color brightGold: "#e8c37e"
  readonly property color rivendellMist: "#d3e1db"
  readonly property color mutedMist: "#8d9d96"
  readonly property color mordorEmber: "#d45122"

  // Classical serif typography with graceful fallback across Linux font setups
  readonly property string serifFont: {
    var fams = Qt.fontFamilies()
    var preferred = ["Garamond", "EB Garamond", "Cormorant Garamond", "Cinzel", "Noto Serif Display", "Noto Serif", "Liberation Serif", "Georgia"]
    for (var i = 0; i < preferred.length; i++) {
      if (fams.indexOf(preferred[i]) !== -1) return preferred[i]
    }
    return "serif"
  }

  // Weather unit: defaults to Imperial (°F), wired to Omarchy's weather widget
  // setting in ~/.config/omarchy/shell.json (and optional lock-explorer weatherUnit).
  property bool useImperial: true

  function parseWeatherUnit(jsonText) {
    try {
      var cfg = JSON.parse(jsonText)
      // Optional explicit override on the lock-explorer plugin entry
      if (cfg && Array.isArray(cfg.plugins)) {
        for (var i = 0; i < cfg.plugins.length; i++) {
          var p = cfg.plugins[i]
          if (p && p.id === "io.github.sirjul1337.lock-explorer" && typeof p.weatherUnit === "string") {
            var pu = p.weatherUnit.toLowerCase()
            if (pu === "metric" || pu === "c") return false
            if (pu === "imperial" || pu === "f") return true
          }
        }
      }
      // Mirror Omarchy bar's omarchy.weather unit setting ("imperial" / "metric")
      var layout = cfg && cfg.bar && cfg.bar.layout
      if (layout && typeof layout === "object") {
        var zones = Object.keys(layout)
        for (var z = 0; z < zones.length; z++) {
          var list = layout[zones[z]]
          if (!Array.isArray(list)) continue
          for (var j = 0; j < list.length; j++) {
            var entry = list[j]
            if (entry && entry.id === "omarchy.weather" && typeof entry.unit === "string") {
              var u = entry.unit.toLowerCase()
              if (u === "metric") return false
              if (u === "imperial") return true
            }
          }
        }
      }
    } catch (e) {}
    return true
  }

  CappedFile {
    path: Quickshell.env("HOME") + "/.config/omarchy/shell.json"
    maxBytes: 65536
    onLoaded: lock.useImperial = lock.parseWeatherUnit(text())
  }

  // Location-based weather via wttr.in (IP auto-located when weather.json is unset),
  // cached in $XDG_RUNTIME_DIR with bounded curl timeout so offline boots never hang.
  LiveWeather {
    id: weather
    lock: lock
  }

  readonly property string weatherTemp: weather.current
    ? (lock.useImperial ? weather.current.temp_F + "°F" : weather.current.temp_C + "°C")
    : ""
  readonly property string weatherDisplay: weatherTemp.length > 0
    ? (weather.condition.length > 0 ? weatherTemp + "  •  " + weather.condition : weatherTemp)
    : ""

  readonly property bool activeInput: lock.authenticatingPassword || lock.passwordText.length > 0

  // Active Omarchy wallpaper with subtle blur and gentle dimming so right-side
  // character portraits and landscapes stay crisp and vivid without crushing #151b1a.
  Wallpaper {
    anchors.fill: parent
    lock: lock
    blur: 0.06
    dim: 0.08
    contrast: 0.0
    vignette: true
    vignetteTop: 0.10
    vignetteMiddle: 0.02
    vignetteBottom: 0.22
  }

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    onClicked: { lock.wakeRequested(); lock.forcePasswordFocus() }
    onPositionChanged: lock.wakeRequested()
  }

  // 1. Top-Left Status Line: ◆ $USER in Lorien Gold + muted Rivendell Mist secondary label
  Row {
    anchors.left: parent.left
    anchors.top: parent.top
    anchors.margins: lock.margin
    opacity: lock.snapshotMode ? 0 : 1
    spacing: 10
    layer.enabled: true
    layer.effect: MultiEffect {
      shadowEnabled: true
      shadowColor: lock.shadowInk
      shadowBlur: 0.85
      shadowScale: 1.03
      shadowVerticalOffset: 2
    }

    Text {
      text: "◆  " + lock.userName.toUpperCase()
      textFormat: Text.PlainText
      color: lock.lorienGold
      font.family: Style.font.family
      font.pixelSize: Style.font.subtitle
      font.weight: Font.DemiBold
      font.letterSpacing: 3
      anchors.verticalCenter: parent.verticalCenter
    }

    Text {
      text: "·  MIDDLE EARTH"
      textFormat: Text.PlainText
      color: lock.withAlpha(lock.rivendellMist, 0.72)
      font.family: Style.font.family
      font.pixelSize: Style.font.subtitle
      font.letterSpacing: 3
      anchors.verticalCenter: parent.verticalCenter
    }
  }

  // 2. Top-Right Lock Indicator: sleek padlock in Lorien Gold + muted Rivendell Mist LOCKED badge
  Row {
    anchors.right: parent.right
    anchors.top: parent.top
    anchors.margins: lock.margin
    opacity: lock.snapshotMode ? 0 : 1
    spacing: 8
    layer.enabled: true
    layer.effect: MultiEffect {
      shadowEnabled: true
      shadowColor: lock.shadowInk
      shadowBlur: 0.85
      shadowScale: 1.03
      shadowVerticalOffset: 2
    }

    Text {
      text: lock.fingerprintConfigured ? "󰆠" : "󰌾"
      textFormat: Text.PlainText
      color: lock.lorienGold
      font.family: Style.font.family
      font.pixelSize: Style.font.subtitle
      anchors.verticalCenter: parent.verticalCenter
    }

    Text {
      text: lock.fingerprintConfigured
        ? lock.fingerprintHint(lock.tr("FINGERPRINT READY")).toUpperCase()
        : lock.tr("LOCKED")
      textFormat: Text.PlainText
      color: lock.withAlpha(lock.rivendellMist, 0.78)
      font.family: Style.font.family
      font.pixelSize: Style.font.subtitle
      font.letterSpacing: 3
      anchors.verticalCenter: parent.verticalCenter
    }
  }

  // 3, 4 & 5. Asymmetric Bottom-Left Editorial Column
  Column {
    id: block
    anchors.left: parent.left
    anchors.bottom: parent.bottom
    anchors.leftMargin: lock.margin
    anchors.bottomMargin: Math.round(lock.margin * 0.78)
    spacing: 13

    // 3. Large high-contrast classical serif clock (wired to Lockscreen Explorer's 12h/24h setting)
    Text {
      visible: !lock.hideTime
      text: lock.clock("HH:mm")
      textFormat: Text.PlainText
      color: lock.rivendellMist
      font.family: lock.serifFont
      font.pixelSize: Math.round(Style.font.baseSize * 8.6)
      font.weight: Font.Bold
      font.letterSpacing: 1
      lineHeight: 0.88
      layer.enabled: true
      layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: lock.shadowInk
        shadowBlur: 1.0
        shadowScale: 1.04
        shadowVerticalOffset: 4
      }
    }

    // 4. Vertical Lorien Gold Accent Rule + Day / Full Date / Weather stack
    Row {
      visible: !lock.hideTime
      spacing: 16

      Rectangle {
        width: 4
        height: dateCol.implicitHeight
        radius: 2
        color: lock.lorienGold
      }

      Column {
        id: dateCol
        spacing: 3

        Text {
          text: lock.date("dddd")
          textFormat: Text.PlainText
          color: lock.rivendellMist
          font.family: lock.serifFont
          font.pixelSize: Style.font.displayLarge
          font.weight: Font.DemiBold
          layer.enabled: true
          layer.effect: MultiEffect {
            shadowEnabled: true
            shadowColor: lock.shadowInk
            shadowBlur: 0.9
            shadowScale: 1.03
            shadowVerticalOffset: 2
          }
        }

        Text {
          text: lock.date("d MMMM yyyy")
          textFormat: Text.PlainText
          color: lock.lorienGold
          font.family: lock.serifFont
          font.pixelSize: Math.round(Style.font.heading * 1.15)
          font.weight: Font.Medium
          font.letterSpacing: 1.2
          layer.enabled: true
          layer.effect: MultiEffect {
            shadowEnabled: true
            shadowColor: lock.shadowInk
            shadowBlur: 0.9
            shadowScale: 1.03
            shadowVerticalOffset: 2
          }
        }

        Text {
          visible: lock.weatherDisplay.length > 0
          text: lock.weatherDisplay
          textFormat: Text.PlainText
          color: lock.withAlpha(lock.rivendellMist, 0.86)
          font.family: lock.serifFont
          font.pixelSize: Style.font.heading
          font.letterSpacing: 1.0
          layer.enabled: true
          layer.effect: MultiEffect {
            shadowEnabled: true
            shadowColor: lock.shadowInk
            shadowBlur: 0.9
            shadowScale: 1.03
            shadowVerticalOffset: 2
          }
        }
      }
    }

    Item { width: 1; height: 6 }

    // 5. Gilded Pill Password Field (300×48, full pill radius, Lorien Gold border & dots)
    PasswordField {
      id: field
      lock: lock
      width: lock.fieldWidth
      height: 48
      radius: 24
      outlineThickness: 2
      showLockGlyph: true
      shakeOnFail: true
      textAlignment: TextInput.AlignLeft
      placeholder: lock.tr("Password")
      color: lock.slateGlass
      textColor: lock.brightGold
      mutedColor: lock.mutedMist
      accentColor: lock.brightGold
      errorColor: lock.mordorEmber
      outlineColor: lock.activeInput ? lock.brightGold : lock.lorienGold
      outlineErrorColor: lock.mordorEmber
    }

    // Lorien Gold password dots when masked; Rivendell Mist when temporarily revealed
    Binding {
      target: field.input
      property: "color"
      value: field.revealed ? lock.rivendellMist : lock.lorienGold
    }

    // Subtle keybind hint (switches to Mordor Ember failed-attempt counter on error)
    Text {
      opacity: lock.snapshotMode ? 0 : 1
      text: lock.failedAttempts > 0
        ? lock.tr(lock.failedAttempts === 1 ? "1 failed attempt" : "%1 failed attempts").arg(lock.failedAttempts)
        : lock.tr("Enter to unlock  •  Esc to clear")
      textFormat: Text.PlainText
      color: lock.failedAttempts > 0 ? lock.mordorEmber : lock.withAlpha(lock.rivendellMist, 0.65)
      font.family: Style.font.family
      font.pixelSize: Style.font.bodySmall
      font.letterSpacing: 1
      layer.enabled: true
      layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: lock.shadowInk
        shadowBlur: 0.85
        shadowScale: 1.03
        shadowVerticalOffset: 2
      }
    }
  }
}
