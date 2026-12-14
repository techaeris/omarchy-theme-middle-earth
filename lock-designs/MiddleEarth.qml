// Middle Earth lockscreen design for Omarchy Lockscreen Explorer.
// Matches the palette and classical serif typography of ~/.config/omarchy/themes/middle-earth/.
// Edit here or with:
//   omarchy-shell lock editDesign my-middleearth
import QtQuick
import QtQuick.Effects
import Quickshell
import qs.Commons
import "../plugins/io.github.sirjul1337.lock-explorer/designs"

DesignBase {
  id: lock
  inputItem: field.input
  chromeRadius: 27

  // Middle Earth visual palette
  readonly property color slateFill: "#151b1a"
  readonly property color slateGlass: Qt.rgba(21 / 255, 27 / 255, 26 / 255, 0.84)
  readonly property color slateScrim: Qt.rgba(21 / 255, 27 / 255, 26 / 255, 0.42)
  readonly property color shadowInk: Qt.rgba(10 / 255, 14 / 255, 13 / 255, 0.90)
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

  // Location-based weather via wttr.in (auto-location when weather.json is unset),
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

  // 1. Active Omarchy wallpaper with light blur and brighter framing (~0.88 brightness)
  // so portraits, landscapes, forest-slate shadows, and outer gold frames stay clear.
  Wallpaper {
    anchors.fill: parent
    lock: lock
    blur: 0.12
    dim: 0.12
    contrast: 0.0
    vignette: true
    vignetteTop: 0.18
    vignetteMiddle: 0.04
    vignetteBottom: 0.20
  }

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    onClicked: { lock.wakeRequested(); lock.forcePasswordFocus() }
    onPositionChanged: lock.wakeRequested()
  }

  // 2 & 3. Centered upper-middle stack on a soft translucent forest-slate backdrop:
  // classical serif clock, Lorien Gold date, and imperial location-based weather.
  Rectangle {
    id: headerCard
    visible: !lock.hideTime
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: authStack.top
    anchors.bottomMargin: Math.round(Math.max(36, Math.min(78, lock.height * 0.062)))
    width: Math.max(headerStack.implicitWidth + 84, 340)
    height: headerStack.implicitHeight + 44
    radius: 24
    color: lock.slateScrim
    border.width: 1
    border.color: lock.withAlpha(lock.lorienGold, 0.22)

    Column {
      id: headerStack
      anchors.centerIn: parent
      spacing: 8

      // Large classical serif clock (wired to Lockscreen Explorer's 12h/24h setting)
      Text {
        anchors.horizontalCenter: parent.horizontalCenter
        text: lock.clock("HH:mm")
        textFormat: Text.PlainText
        color: lock.rivendellMist
        font.family: lock.serifFont
        font.pixelSize: Math.round(Style.font.baseSize * 8.5)
        font.weight: Font.Normal
        font.letterSpacing: 2
        layer.enabled: true
        layer.effect: MultiEffect {
          shadowEnabled: true
          shadowColor: lock.shadowInk
          shadowBlur: 0.9
          shadowScale: 1.02
          shadowVerticalOffset: 3
        }
      }

      // Uppercase spaced Lorien Gold date (e.g. MONDAY • DECEMBER 14)
      Text {
        anchors.horizontalCenter: parent.horizontalCenter
        text: (lock.date("dddd") + "  •  " + lock.date("MMMM d")).toUpperCase()
        textFormat: Text.PlainText
        color: lock.lorienGold
        font.family: lock.serifFont
        font.pixelSize: Math.round(Style.font.baseSize * 1.55)
        font.weight: Font.DemiBold
        font.letterSpacing: 4.5
        layer.enabled: true
        layer.effect: MultiEffect {
          shadowEnabled: true
          shadowColor: lock.shadowInk
          shadowBlur: 0.85
          shadowScale: 1.03
          shadowVerticalOffset: 2
        }
      }

      // Clean single-line location-based weather readout (e.g. 64°F • Clear)
      Text {
        visible: lock.weatherDisplay.length > 0
        anchors.horizontalCenter: parent.horizontalCenter
        topPadding: 4
        text: lock.weatherDisplay
        textFormat: Text.PlainText
        color: lock.withAlpha(lock.rivendellMist, 0.92)
        font.family: lock.serifFont
        font.pixelSize: Math.round(Style.font.baseSize * 1.45)
        font.weight: Font.Normal
        font.letterSpacing: 1.8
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

  // 4 & 5. Centered gilded pill password box & spaced uppercase Lorien Gold username
  Column {
    id: authStack
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.verticalCenter: parent.verticalCenter
    anchors.verticalCenterOffset: Math.round(lock.height * 0.10)
    spacing: 18

    PasswordField {
      id: field
      lock: lock
      anchors.horizontalCenter: parent.horizontalCenter
      width: 340
      height: 54
      radius: 27
      outlineThickness: 2
      showLockGlyph: false
      shakeOnFail: true
      textAlignment: TextInput.AlignHCenter
      placeholder: lock.tr("Enter password")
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

    // Spaced uppercase Lorien Gold username ($USER)
    Text {
      anchors.horizontalCenter: parent.horizontalCenter
      opacity: lock.snapshotMode ? 0 : 1
      text: lock.userName.toUpperCase()
      textFormat: Text.PlainText
      color: lock.lorienGold
      font.family: lock.serifFont
      font.pixelSize: Math.round(Style.font.baseSize * 1.35)
      font.weight: Font.DemiBold
      font.letterSpacing: 4.5
      layer.enabled: true
      layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: lock.shadowInk
        shadowBlur: 0.9
        shadowScale: 1.04
        shadowVerticalOffset: 2
      }
    }
  }
}
