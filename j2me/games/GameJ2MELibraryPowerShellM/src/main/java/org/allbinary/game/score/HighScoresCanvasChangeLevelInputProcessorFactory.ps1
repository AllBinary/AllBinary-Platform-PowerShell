# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoresCanvasChangeLevelInputProcessorFactory : JObject {
    static [string] $jinterfaces = ' HighScoresCanvasInputProcessorFactoryInterface '

    [void] initFields_HighScoresCanvasChangeLevelInputProcessorFactory() {
    }

    [object] jinit_HighScoresCanvasChangeLevelInputProcessorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HighScoresCanvasChangeLevelInputProcessorFactory()
        return $this
    }
    [object] getInstance_1($highScoresCanvas) {
        return [HighScoresCanvasLevelChangeInputProcessor]::new().jinit_HighScoresCanvasLevelChangeInputProcessor_1($highScoresCanvas)
        return $null
    }
}


