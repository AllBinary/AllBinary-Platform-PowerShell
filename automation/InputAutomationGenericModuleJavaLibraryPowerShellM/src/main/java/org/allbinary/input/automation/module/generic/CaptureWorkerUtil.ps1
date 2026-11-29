# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic

class CaptureWorkerUtil : JObject {
    [object] $logUtil = $null

    [void] initFields_CaptureWorkerUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CaptureWorkerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CaptureWorkerUtil()
        return $this
    }
    static [void] processProfileActionConditions_2($vector, $frame) {
        $logUtil_l = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $logUtil_l.putF_3($commonStrings.START, 'CaptureWorkerUtil', 'processProfileActionConditions')
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $profileActionConditionInterface = $vector.get_1($index)
            if ($profileActionConditionInterface.shouldProcess_1($frame)) {
                $profileActionConditionInterface.process_1($frame)
            } else {
            }
        }
    }
}


