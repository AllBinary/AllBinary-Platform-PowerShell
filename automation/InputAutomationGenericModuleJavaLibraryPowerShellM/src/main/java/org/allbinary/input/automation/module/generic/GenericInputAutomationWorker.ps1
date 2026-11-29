# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic

class GenericInputAutomationWorker : AbstractInputAutomationWorker {
    [object] $logUtil = $null
    [object] $PROCESS_DATA_WORKER_RESULTS = $null
    [object] $lastFrame = $null
    [object] $frame = $null
    [object] $genericProfile = $null

    [void] initFields_GenericInputAutomationWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.PROCESS_DATA_WORKER_RESULTS = 'processDataWorkerResults'
        $this.lastFrame = [JR]::i32(-1)
    }
    [object] jinit_GenericInputAutomationWorker_4($inputAutomationActionInterface_l, $genericProfile_l, $motionRectangleConstraintsInterface, $imageComparatorConstraintsInterface) {
        $this.jinit_AbstractInputAutomationWorker_1($inputAutomationActionInterface_l)
        $this.initFields_GenericInputAutomationWorker()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.setCaptureWorker_1([GenericProfileCaptureWorkerFactory]::getInstance_1($genericProfile_l))
        $this.setInputAutomationActionInterface_1($inputAutomationActionInterface_l)
        $this.setImageComparisonWorker_1([ImageComparisonWorker]::new().jinit_ImageComparisonWorker_1($imageComparatorConstraintsInterface))
        $this.setMotionRectanglesWorker_1([MotionRectanglesWorker]::new().jinit_MotionRectanglesWorker_1($motionRectangleConstraintsInterface))
        $this.setGenericProfile_1($genericProfile_l)
        $vector = $this.getGenericProfile_0().getGenericProfileDataWorkerTypeVector_0()
        $size = $vector.size_0()
        $index_l = 0
        for (; ($index_l -lt $size); $index_l++) {
            $genericProfileDataWorkerType = $vector.get_1($index_l)
            $this.logUtil.putF_3(('Adding Listener: ' + [JR]::str($genericProfileDataWorkerType)), $this, $this.commonStrings.CONSTRUCTOR)
            if (([JR]::eq($genericProfileDataWorkerType, [GenericProfileDataWorkerType]::COMPARISON))) {
                $this.getCaptureWorker_0().addListenerInterface_1($this.getImageComparisonWorker_0())
            } elseif (([JR]::eq($genericProfileDataWorkerType, [GenericProfileDataWorkerType]::MOTION))) {
                $this.getImageComparisonWorker_0().addListenerInterface_1($this.getMotionRectanglesWorker_0())
            }
        }
        return $this
    }
    [void] processDataWorkerResults_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.PROCESS_DATA_WORKER_RESULTS)
        $this.waitForDataWorkers_0()
        $cacheInterface = [CapturedBufferedImagesCacheSingleton]::getInstance_0()
        $keyArray = $cacheInterface.keySet_0().toArray_0()
        if (($keyArray.Length -gt 0)) {
            $this.logUtil.putF_3('Image Available', $this, $this.PROCESS_DATA_WORKER_RESULTS)
            $this.setFrame_1($keyArray[[JR]::i32($keyArray.Length - 1)])
            if (($this.getFrame_0() -gt $this.lastFrame)) {
                $this.logUtil.putF_3(('Processing new frame: ' + [JR]::str($this.getFrame_0())), $this, $this.PROCESS_DATA_WORKER_RESULTS)
                $hashMap = $this.getGenericProfile_0().getGenericProfileActions_0().getHashMap_0()
                $set = $hashMap.keySet_0()
                $this.logUtil.putF_3((('Processing ' + [JR]::str($set.size_0())) + 'Actions'), $this, $this.PROCESS_DATA_WORKER_RESULTS)
                $actionNameArray = $set.toArray_0()
                $size = $actionNameArray.Length
                $index_l = 0
                for (; ($index_l -lt $size); $index_l++) {
                    $actionNameString = $actionNameArray[$index_l]
                    $this.logUtil.putF_3(('Processing Action: ' + $actionNameString), $this, $this.PROCESS_DATA_WORKER_RESULTS)
                    $genericProfileAction = $hashMap.get_1($actionNameString)
                    $genericProfileActionScript = $genericProfileAction.getGenericProfileActionScript_0()
                    $vector = $genericProfileActionScript.getProfileActionConditionInterfaceVector_0()
                    [CaptureWorkerUtil]::processProfileActionConditions_2($vector, $this.getFrame_0())
                }
                $this.lastFrame = $this.getFrame_0()
            }
        } else {
            $this.logUtil.putF_3('Image Not Available', $this, $this.PROCESS_DATA_WORKER_RESULTS)
        }
    }
    [void] process_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.PROCESS)
        $this.startDataWorkers_0()
        $this.processDataWorkerResults_0()
    }
    [object] getGenericProfile_0() {
        return $this.genericProfile
        return $null
    }
    [void] setGenericProfile_1($genericProfile_l) {
        $this.genericProfile = $genericProfile_l
    }
    [object] getFrame_0() {
        return $this.frame
        return $null
    }
    [void] setFrame_1($frame_l) {
        $this.frame = $frame_l
    }
}


