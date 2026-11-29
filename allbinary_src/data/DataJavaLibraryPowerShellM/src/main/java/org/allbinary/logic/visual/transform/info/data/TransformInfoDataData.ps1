# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.data

class TransformInfoDataData : JObject {
    [object] $UNCRYPTED_EXTENSION = $null
    [object] $ENCRYPTED_EXTENSION = $null
    static [object] $instance = $null

    static TransformInfoDataData() {
        [TransformInfoDataData]::instance = [TransformInfoDataData]::new().jinit_TransformInfoDataData_0()
    }

    [void] initFields_TransformInfoDataData() {
        $this.UNCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().UNCRYPTED_EXTENSION
        $this.ENCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().ENCRYPTED_EXTENSION
    }
    static [object] getInstance_0() {
        return [TransformInfoDataData]::instance
        return $null
    }
    [object] jinit_TransformInfoDataData_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoDataData()
        return $this
    }
}


