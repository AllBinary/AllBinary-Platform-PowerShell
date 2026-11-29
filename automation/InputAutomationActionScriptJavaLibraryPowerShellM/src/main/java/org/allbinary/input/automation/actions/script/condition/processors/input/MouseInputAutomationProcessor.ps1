# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class MouseInputAutomationProcessor : JObject {

    [void] initFields_MouseInputAutomationProcessor() {
    }
    [object] jinit_MouseInputAutomationProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_MouseInputAutomationProcessor()
        return $this
    }
    static [void] process_1($mouseActionScriptInputInterface) {
        $logUtil = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Start - Processing Mouse Input at: ').append_1($mouseActionScriptInputInterface.getPoint_0().toString_0()).append_1(' clicks: ').appendint_1($mouseActionScriptInputInterface.getButtonClicks_0()).toString_0(), 'MouseInputAutomationProcessor', $commonStrings.PROCESS)
        $inputRobotInterface = $mouseActionScriptInputInterface.getInputRobotInterface_0()
        if ((($mouseActionScriptInputInterface.getPoint_0().x -ne [JR]::i32(-1)) -and ($mouseActionScriptInputInterface.getPoint_0().y -ne [JR]::i32(-1)))) {
            $inputRobotInterface.mouseMove_1($mouseActionScriptInputInterface.getPoint_0())
        }
        [Thread]::sleep_1($mouseActionScriptInputInterface.getTime_0())
        if (($mouseActionScriptInputInterface.getButtonClicks_0() -ne 0)) {
            $inputRobotInterface.mousePress_1($mouseActionScriptInputInterface.getButtonClicks_0())
            [Thread]::sleep_1($mouseActionScriptInputInterface.getTime_0())
            $inputRobotInterface.mouseRelease_1($mouseActionScriptInputInterface.getButtonClicks_0())
        }
        [Thread]::sleep_1($mouseActionScriptInputInterface.getTime_0())
    }
}


