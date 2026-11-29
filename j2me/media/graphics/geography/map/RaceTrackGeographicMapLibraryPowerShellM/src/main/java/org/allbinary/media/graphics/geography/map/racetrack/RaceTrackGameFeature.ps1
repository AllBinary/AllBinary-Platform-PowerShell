# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGameFeature : GameFeature {
    static [object] $MINI_MAP = $null
    static [object] $AUTO_FINISH_AI = $null

    static RaceTrackGameFeature() {
        [RaceTrackGameFeature]::MINI_MAP = [RaceTrackGameFeature]::new().jinit_RaceTrackGameFeature_1('Mini Map')
        [RaceTrackGameFeature]::AUTO_FINISH_AI = [RaceTrackGameFeature]::new().jinit_RaceTrackGameFeature_1('Auto Finish AI')
    }

    [void] initFields_RaceTrackGameFeature() {
    }
    [object] jinit_RaceTrackGameFeature_1($name_l) {
        $this.jinit_GameFeature_1($name_l)
        $this.initFields_RaceTrackGameFeature()
        return $this
    }
}


