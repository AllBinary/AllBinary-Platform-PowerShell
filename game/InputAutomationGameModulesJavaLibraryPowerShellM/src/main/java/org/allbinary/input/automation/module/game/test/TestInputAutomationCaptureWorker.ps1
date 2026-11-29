# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.test

class TestInputAutomationCaptureWorker : AbstractInputAutomationWorker {
    [object] $logUtil = $null
    [object] $genericProfileActions = $null
    [object] $MESSAGE = $null
    [object] $PROCESS_DATA_WORKER_RESULTS = $null
    [object] $IMAGE_AVAILABLE_SO_PROCESSING = $null
    [object] $IMAGE_NOT_AVAILABLE = $null

    [void] initFields_TestInputAutomationCaptureWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.MESSAGE = 'GenericInputAutomationCaptureWorker'
        $this.PROCESS_DATA_WORKER_RESULTS = 'processDataWorkerResults'
        $this.IMAGE_AVAILABLE_SO_PROCESSING = 'Image Available so processing'
        $this.IMAGE_NOT_AVAILABLE = 'Image Not Available'
    }
    [object] jinit_TestInputAutomationCaptureWorker_4($inputAutomationActionInterface_l, $genericProfileActions_l, $imageComparatorConstraintsInterface, $motionRectangleConstraintsInterface) {
        $this.jinit_AbstractInputAutomationWorker_1($inputAutomationActionInterface_l)
        $this.initFields_TestInputAutomationCaptureWorker()
        $this.logUtil.putF_3($this.MESSAGE, $this, $this.commonStrings.CONSTRUCTOR)
        $this.setGenericProfileActions_1($genericProfileActions_l)
        return $this
    }
    [void] processDataWorkerResults_0() {
        $cacheInterface = [CapturedBufferedImagesCacheSingleton]::getInstance_0()
        if (($cacheInterface.keySet_0().size_0() -gt 0)) {
            $this.logUtil.putF_3($this.IMAGE_AVAILABLE_SO_PROCESSING, $this, $this.PROCESS_DATA_WORKER_RESULTS)
            $anyType = $cacheInterface.keySet_0().toArray_0()[0]
            $hashMap = $this.getGenericProfileActions_0().getHashMap_0()
            $set = $hashMap.keySet_0()
            $actionNameArray = $set.toArray_0()
            $size = $actionNameArray.Length
            $index_l = 0
            for (; ($index_l -lt $size); $index_l++) {
                $actionNameString = $actionNameArray[$index_l]
                $genericProfileAction = $hashMap.get_1($actionNameString)
                $genericProfileActionScript = $genericProfileAction.getGenericProfileActionScript_0()
                $vector = $genericProfileActionScript.getProfileActionConditionInterfaceVector_0()
            }
            $cacheInterface.get_1($anyType)
        } else {
            $this.logUtil.putF_3($this.IMAGE_NOT_AVAILABLE, $this, $this.PROCESS_DATA_WORKER_RESULTS)
        }
    }
    [void] process_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.PROCESS)
        $this.startDataWorkers_0()
        $this.processDataWorkerResults_0()
    }
    [object] getGenericProfileActions_0() {
        return $this.genericProfileActions
        return $null
    }
    [void] setGenericProfileActions_1($genericProfileActions_l) {
        $this.genericProfileActions = $genericProfileActions_l
    }
}


