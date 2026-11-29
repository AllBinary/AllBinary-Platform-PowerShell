# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoresBase : JObject {
    static [string] $jinterfaces = ' HighScoresFactoryInterface '
    [object] $commonStrings = $null

    [void] initFields_HighScoresBase() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_HighScoresBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_HighScoresBase()
        return $this
    }
    [void] fetchHighScores_2($gameInfo, $highScoresResultsListener) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] fetchHighScoresPreload_3($gameInfo, $highScoresResultsListener, $preload) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [object] createHighScoresHelper_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


