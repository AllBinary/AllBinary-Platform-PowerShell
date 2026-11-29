# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyboardInputAutomationProcessor : JObject {

    [void] initFields_KeyboardInputAutomationProcessor() {
    }
    [object] jinit_KeyboardInputAutomationProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_KeyboardInputAutomationProcessor()
        return $this
    }
    static [void] process_1($keyActionScriptInputInterface) {
        $logUtil = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $logUtil.putF_3(([CommonLabels]::getInstance_0().START + $keyActionScriptInputInterface.toString_0()), 'KeyInputAutomationProcessor', $commonStrings.PROCESS)
        $inputRobotInterface = $keyActionScriptInputInterface.getInputRobotInterface_0()
        $integer = $keyActionScriptInputInterface.getKeyArray_0()
        if (($keyActionScriptInputInterface.getDelayBetweenKeys_0() -eq 0)) {
            $index = 0
            for (; ($index -lt $keyActionScriptInputInterface.getKeyArray_0().Length); $index++) {
                if ($keyActionScriptInputInterface.isPress_0()) {
                    $inputRobotInterface.keyPress_1($integer[$index])
                }
            }
            [Thread]::sleep_1($keyActionScriptInputInterface.getTime_0())
            $index = [JR]::i32($keyActionScriptInputInterface.getKeyArray_0().Length - 1)
            for (; ($index -ge 0); $index--) {
                if ($keyActionScriptInputInterface.isRelease_0()) {
                    $inputRobotInterface.keyRelease_1($integer[$index])
                }
            }
        } else {
            $index = 0
            for (; ($index -lt $keyActionScriptInputInterface.getKeyArray_0().Length); $index++) {
                if ($keyActionScriptInputInterface.isPress_0()) {
                    $inputRobotInterface.keyPress_1($integer[$index])
                }
                [Thread]::sleep_1($keyActionScriptInputInterface.getTime_0())
                if ($keyActionScriptInputInterface.isRelease_0()) {
                    $inputRobotInterface.keyRelease_1($integer[$index])
                }
                $timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1($keyActionScriptInputInterface.getDelayBetweenKeys_0())
                $toLong = 0
                while (((-not $timeHelper.isTimeTNT_0()) -or ($toLong -gt 6000))) {
                    $toLong++
                    [Thread]::sleep_1(50)
                }
            }
        }
    }
}


