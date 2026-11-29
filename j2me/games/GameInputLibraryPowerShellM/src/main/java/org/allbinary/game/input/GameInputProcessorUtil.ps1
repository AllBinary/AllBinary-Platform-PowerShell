# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameInputProcessorUtil : JObject {

    [void] initFields_GameInputProcessorUtil() {
    }

    [object] jinit_GameInputProcessorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameInputProcessorUtil()
        return $this
    }
    static [void] init_1($inputProcessorArray) {
        $noInputProcessor = [GameInputProcessor]::getInstance_0()
        $total = [InputFactory]::getInstance_0().MAX
        $index = 0
        for (; ($index -lt $total); $index++) {
            $inputProcessorCanBeNull = $inputProcessorArray[$index]
            if (([JR]::isNull($inputProcessorCanBeNull))) {
                $inputProcessorArray[$index] = $noInputProcessor
            }
        }
    }
}


