pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Widgets
import Caelestia.Multimedia

IconImage {
    id: root

    required property color colour

    asynchronous: true

    layer.enabled: true
    layer.effect: Colouriser {
        sourceColor: analyser.item?.dominantColour ?? "black"
        colorizationColor: root.colour

        // The icon provider is not thread-safe. Asking it for this icon while the async load
        // is still in the pixmap reader thread crashes in QIcon::pixmap, so wait for the load.
        Loader {
            id: analyser

            active: root.status === Image.Ready

            sourceComponent: VisualAnalyser {
                source: root.source
            }
        }
    }
}
