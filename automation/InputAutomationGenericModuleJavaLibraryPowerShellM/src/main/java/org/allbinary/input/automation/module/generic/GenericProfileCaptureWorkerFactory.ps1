# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic

class GenericProfileCaptureWorkerFactory : JObject {

    [void] initFields_GenericProfileCaptureWorkerFactory() {
    }
    [object] jinit_GenericProfileCaptureWorkerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfileCaptureWorkerFactory()
        return $this
    }
    static [object] getInstance_1($genericProfile) {
        $vector = $genericProfile.getGenericProfileDataWorkerTypeVector_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $genericProfileDataWorkerType = $vector.get_1($index)
            if (([JR]::eq($genericProfileDataWorkerType, [GenericProfileDataWorkerType]::SCREEN_CAPTURE))) {
                return [ScreenCaptureImagesWorker]::new().jinit_ScreenCaptureImagesWorker_0()
            } elseif (([JR]::eq($genericProfileDataWorkerType, [GenericProfileDataWorkerType]::SAVED_CAPTURE))) {
                return [SavedCaptureImagesWorker]::new().jinit_SavedCaptureImagesWorker_1($genericProfileDataWorkerType)
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No CaptureWorkerInterface specified in GenericProfile'))
        return $null
    }
}


