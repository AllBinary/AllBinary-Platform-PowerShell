# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping.event

class InputMappingEventHandler : BasicEventHandler {
    static [object] $gameKeyEventHandler = $null

    static InputMappingEventHandler() {
        [InputMappingEventHandler]::gameKeyEventHandler = [InputMappingEventHandler]::new().jinit_InputMappingEventHandler_0()
    }

    [void] initFields_InputMappingEventHandler() {
    }
    [object] jinit_InputMappingEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_InputMappingEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [InputMappingEventHandler]::gameKeyEventHandler
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $inputMappingEventListenerInterface = $eventListenerInterface
        $inputMappingEventListenerInterface.onInputMappingEvent_1($eventObject)
    }
}


