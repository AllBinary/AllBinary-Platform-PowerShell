# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfigData : JObject {
    [object] $NAME = $null
    [object] $VARKEY = $null
    [object] $UNCRYPTED_EXTENSION = $null
    [object] $ENCRYPTED_EXTENSION = $null
    static [object] $instance = $null

    static TransformInfoObjectConfigData() {
        [TransformInfoObjectConfigData]::instance = [TransformInfoObjectConfigData]::new().jinit_TransformInfoObjectConfigData_0()
    }

    [void] initFields_TransformInfoObjectConfigData() {
        $this.NAME = 'OBJECTCONFIG_NAME'
        $this.VARKEY = '$'
        $this.UNCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().UNCRYPTED_EXTENSION
        $this.ENCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().ENCRYPTED_EXTENSION
    }
    static [object] getInstance_0() {
        return [TransformInfoObjectConfigData]::instance
        return $null
    }
    [object] jinit_TransformInfoObjectConfigData_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoObjectConfigData()
        return $this
    }
}


