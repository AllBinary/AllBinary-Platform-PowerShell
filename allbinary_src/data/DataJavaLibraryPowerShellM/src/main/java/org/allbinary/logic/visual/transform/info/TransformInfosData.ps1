# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfosData : JObject {
    [object] $NAME = $null
    [object] $GROUP = $null
    [object] $ALL = $null
    [object] $PREVIEW = $null
    [object] $SMALL_PREVIEW = $null
    static [object] $instance = $null

    static TransformInfosData() {
        [TransformInfosData]::instance = [TransformInfosData]::new().jinit_TransformInfosData_0()
    }

    [void] initFields_TransformInfosData() {
        $this.NAME = 'TRANSFORM_INFOS_NAME'
        $this.GROUP = 'TRANSFORM_INFOS_GROUP'
        $this.ALL = 'TRANSFORM_INFOS_ALL'
        $this.PREVIEW = 'TRANSFORM_INFOS_PREVIEW'
        $this.SMALL_PREVIEW = 'TRANSFORM_INFOS_SMALL_PREVIEW'
    }
    [object] jinit_TransformInfosData_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfosData()
        return $this
    }
    static [object] getInstance_0() {
        return [TransformInfosData]::instance
        return $null
    }
}


