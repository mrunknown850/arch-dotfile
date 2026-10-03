import "../common"
import Quickshell.Services.Pipewire

ExtendableSlider {
    id: root
    readonly property PwNode dev: Pipewire.defaultAudioSink
    PwObjectTracker {
        objects: [root.dev]
    }

    function getVolumeTier(_p) {
        if (_p < 0.3)
            return "low";
        if (_p < 0.65)
            return "mid";
        return "high";
    }

    tooltip: `${Math.round(root.dev?.audio?.volume * 100)}%`
    iconSrc: {
        if (dev?.audio?.muted)
            return "../assets/actioncenter/audio/volume-muted.svg";
        return `../assets/actioncenter/audio/volume-${getVolumeTier(root.dev?.audio?.volume ?? 0)}.svg`;
    }

    value: root.dev?.audio?.volume ?? 0
    onClickedSlider: {
        dev.audio.volume = value;
    }
    triggerFunction: function () {
        dev.audio.muted = !root.dev?.audio?.muted;
    }
}
