pragma Singleton
import QtQuick

QtObject {
    // Surfaces — deep space charcoal
    readonly property color bg:          "#07090F"
    readonly property color bgSoft:      "#0B0E16"
    readonly property color surface:     "#10141F"
    readonly property color surfaceHi:   "#161B2A"
    readonly property color surfaceDeep: "#0A0D15"
    readonly property color border:      "#1E2434"
    readonly property color borderHi:    "#2C3550"

    // Text
    readonly property color text:      "#E9ECF5"
    readonly property color textDim:   "#9AA3B8"
    readonly property color textFaint: "#5C6579"

    // Brand gradient: violet -> sky
    readonly property color accent:   "#8B7CFF"
    readonly property color accent2:  "#38BDF8"
    readonly property color accentHi: "#A79BFF"

    // Semantics
    readonly property color success:     "#34D399"
    readonly property color successDeep: "#2DD4BF"
    readonly property color warning:     "#FBBF24"
    readonly property color danger:      "#FB7185"
    readonly property color dangerDeep:  "#F472B6"
    readonly property color info:        "#60A5FA"

    readonly property int radius:   16
    readonly property int radiusSm: 11

    readonly property string fontFamily: "Segoe UI"
    readonly property string monoFamily: "Consolas"

    function alpha(c, a) {
        return Qt.rgba(c.r, c.g, c.b, a)
    }
}
