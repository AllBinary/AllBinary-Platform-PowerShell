# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.viewObject

class TransformInfoObjectData : JObject {
    [object] $UNCRYPTED_EXTENSION = $null
    [object] $ENCRYPTED_EXTENSION = $null
    static [object] $instance = $null

    static TransformInfoObjectData() {
        [TransformInfoObjectData]::instance = [TransformInfoObjectData]::new().jinit_TransformInfoObjectData_0()
    }

    [void] initFields_TransformInfoObjectData() {
        $this.UNCRYPTED_EXTENSION = 'class'
        $this.ENCRYPTED_EXTENSION = 'abw'
    }
    static [object] getInstance_0() {
        return [TransformInfoObjectData]::instance
        return $null
    }
    [object] jinit_TransformInfoObjectData_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoObjectData()
        return $this
    }
}


