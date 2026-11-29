# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile

class SavedCaptureGenericProfileDataWorkerType : GenericProfileDataWorkerType {
    [object] $path = $null
    [object] $lastFrame = 0
    static [object] $SAVED_CAPTURE = $null

    static SavedCaptureGenericProfileDataWorkerType() {
        [SavedCaptureGenericProfileDataWorkerType]::SAVED_CAPTURE = [SavedCaptureGenericProfileDataWorkerType]::new().jinit_SavedCaptureGenericProfileDataWorkerType_3(('Saved ' + [InputImageType]::CAPTURE.getName_0()), "c:\share\captures\2\", 100)
    }

    [void] initFields_SavedCaptureGenericProfileDataWorkerType() {
    }
    [object] jinit_SavedCaptureGenericProfileDataWorkerType_3($name_l, $path_l, $lastFrame_l) {
        $this.jinit_GenericProfileDataWorkerType_1($name_l)
        $this.initFields_SavedCaptureGenericProfileDataWorkerType()
        $this.setPath_1($path_l)
        $this.setLastFrame_1($lastFrame_l)
        return $this
    }
    [object] getPath_0() {
        return $this.path
        return $null
    }
    [void] setPath_1($path_l) {
        $this.path = $path_l
    }
    [object] getLastFrame_0() {
        return $this.lastFrame
        return $null
    }
    [void] setLastFrame_1($lastFrame_l) {
        $this.lastFrame = $lastFrame_l
    }
}


