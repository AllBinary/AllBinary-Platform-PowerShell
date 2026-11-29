# Generated Code Do Not Modify
# package org.allbinary.canvas

class CustomGameMenuUtil : JObject {

    [void] initFields_CustomGameMenuUtil() {
    }

    [object] jinit_CustomGameMenuUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CustomGameMenuUtil()
        return $this
    }
    static [void] add_1($canvas) {
        $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
        if ([AppletUtil]::isAppletLoader_1($canvas)) {
        } elseif ([J2MEUtil]::isHTML_0()) {
        } else {
            $canvas.addCommand_1($gameCommandsFactory.EXIT_COMMAND)
        }
    }
}


