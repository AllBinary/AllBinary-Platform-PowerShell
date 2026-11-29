# Generated Code Do Not Modify
# package org.allbinary.input.automation.module

class TestInputAutomationActionWorker : AbstractInputAutomationWorker {
    [object] $logUtil = $null
    [object] $sleep = 0

    [void] initFields_TestInputAutomationActionWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TestInputAutomationActionWorker_4($sleep_l, $inputAutomationActionInterface_l, $imageComparatorConstraintsInterface, $motionRectangleConstraintsInterface) {
        $this.jinit_AbstractInputAutomationWorker_1($inputAutomationActionInterface_l)
        $this.initFields_TestInputAutomationActionWorker()
        $this.logUtil.putF_3('BasicTestAttackWorder', $this, $this.commonStrings.CONSTRUCTOR)
        $this.sleep = $sleep_l
        return $this
    }
    [void] processBetweenWorkers_0() {
        [Thread]::sleep_1(2000)
    }
    [void] process_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.PROCESS)
        $hashtable = [InputRobotFactory]::getInstance_0().get_0()
        $set = $hashtable.keySet_0()
        $inputTypeNameArray = $set.toArray_0()
        $size = $inputTypeNameArray.Length
        $index_l = 0
        for (; ($index_l -lt $size); $index_l++) {
            $inputTypeNameString = $inputTypeNameArray[$index_l]
            $robot = $hashtable.get_1($inputTypeNameString)
            if (($this.sleep -gt 0)) {
                [Thread]::sleep_1($this.sleep)
            }
        }
    }
}


