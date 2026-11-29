# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

class AboutCommandProcessor : JObject {
    static [object] $instance = $null

    static AboutCommandProcessor() {
        [AboutCommandProcessor]::instance = [AboutCommandProcessor]::new().jinit_AboutCommandProcessor_0()
    }

    [void] initFields_AboutCommandProcessor() {
    }

    [object] jinit_AboutCommandProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_AboutCommandProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [AboutCommandProcessor]::instance
        return $null
    }
    [void] process_3($midletCommandListener, $command, $canvas) {
        $midletCommandListener.commandAction_2($command, $canvas)
    }
}


