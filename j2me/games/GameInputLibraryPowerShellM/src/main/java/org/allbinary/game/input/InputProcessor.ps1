# Generated Code Do Not Modify
# package org.allbinary.game.input

class InputProcessor : JObject {
    [object] $gameInputStrings = $null

    [void] initFields_InputProcessor() {
        $this.gameInputStrings = [GameInputStrings]::getInstance_0()
    }

    [object] jinit_InputProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputProcessor()
        return $this
    }
    [void] keyPressedByDevice_2($keyCode, $deviceId) {
    }
    [void] keyReleasedByDevice_3($canvas, $keyCode, $deviceId) {
    }
}


