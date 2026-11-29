# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoresCanvasNoInputProcessorFactory : JObject {
    static [string] $jinterfaces = ' HighScoresCanvasInputProcessorFactoryInterface '

    [void] initFields_HighScoresCanvasNoInputProcessorFactory() {
    }

    [object] jinit_HighScoresCanvasNoInputProcessorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HighScoresCanvasNoInputProcessorFactory()
        return $this
    }
    [object] getInstance_1($highScoresCanvas) {
        return [HighScoresCanvasInputProcessor]::new().jinit_HighScoresCanvasInputProcessor_1($highScoresCanvas)
        return $null
    }
}


