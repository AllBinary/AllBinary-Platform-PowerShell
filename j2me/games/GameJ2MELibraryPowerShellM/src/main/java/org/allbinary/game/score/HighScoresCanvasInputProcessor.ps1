# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoresCanvasInputProcessor : PlayerGameInput {
    [object] $highScoresCanvas = $null

    [void] initFields_HighScoresCanvasInputProcessor() {
    }
    [object] jinit_HighScoresCanvasInputProcessor_1($highScoresCanvas_l) {
        $this.jinit_PlayerGameInput_3([BasicArrayListD]::new().jinit_BasicArrayListD_0(), [BasicArrayListD]::new().jinit_BasicArrayListD_0(), [JR]::i32(-1))
        $this.initFields_HighScoresCanvasInputProcessor()
        $this.highScoresCanvas = $highScoresCanvas_l
        return $this
    }
    [void] open_0() {
    }
    [void] close_0() {
    }
    [void] onPressGameKeyEvent_1($gameKeyEvent) {
        ([PlayerGameInput]$this).onPressGameKeyEvent_1($gameKeyEvent)
        $this.update_0()
    }
    [void] onDownGameKeyEvent_1($gameKeyEvent) {
        ([PlayerGameInput]$this).onDownGameKeyEvent_1($gameKeyEvent)
        $this.update_0()
    }
    [void] onUpGameKeyEvent_1($gameKeyEvent) {
        ([PlayerGameInput]$this).onUpGameKeyEvent_1($gameKeyEvent)
        $this.update_0()
    }
    [void] paint_1($graphics) {
    }
    [object] getHighScoresCanvas_0() {
        return $this.highScoresCanvas
        return $null
    }
}


