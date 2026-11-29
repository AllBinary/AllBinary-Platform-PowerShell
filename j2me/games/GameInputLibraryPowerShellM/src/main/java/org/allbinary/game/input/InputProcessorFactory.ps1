# Generated Code Do Not Modify
# package org.allbinary.game.input

class InputProcessorFactory : JObject {
    [object] $inputProcessor = $null
    static [object] $instance = $null

    static InputProcessorFactory() {
        [InputProcessorFactory]::instance = [InputProcessorFactory]::new().jinit_InputProcessorFactory_0()
    }

    [void] initFields_InputProcessorFactory() {
        $this.inputProcessor = [InputProcessor]::new().jinit_InputProcessor_0()
    }

    [object] jinit_InputProcessorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputProcessorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [InputProcessorFactory]::instance
        return $null
    }
    [object] getInputProcessor_0() {
        return $this.inputProcessor
        return $null
    }
}


