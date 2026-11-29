# Generated Code Do Not Modify
# package javax.microedition.lcdui

class NullCanvas : Canvas {
    static [object] $NULL_CANVAS = $null

    static NullCanvas() {
        [NullCanvas]::NULL_CANVAS = [NullCanvas]::new().jinit_NullCanvas_0()
    }

    [void] initFields_NullCanvas() {
    }
    [object] jinit_NullCanvas_0() {
        $this.jinit_Canvas_0()
        $this.initFields_NullCanvas()
        return $this
    }
    [void] setFullScreenMode_1($mode) {
    }
    [void] sizeChanged_2($w, $h) {
    }
    [object] getCommandStack_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] isCommand_1($command) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] addCommand_1($command) {
    }
    [void] removeCommand_1($command) {
    }
    [void] removeAllCommands_0() {
    }
    [void] setCommandListener_1($l) {
    }
    [object] getCustomCommandListener_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] isPaused_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] removePauseCommand_0() {
    }
    [void] pause_0() {
    }
    [void] unPause_0() {
    }
    [void] process_0() {
    }
    [void] paint_1($graphics) {
    }
    [void] destroy_0() {
    }
    [void] setPaused_1($isPaused) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] pointerDragged_2($x, $y) {
    }
    [void] pointerPressed_2($x, $y) {
    }
    [void] pointerReleased_2($x, $y) {
    }
}


