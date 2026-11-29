# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoData : JObject {
    [object] $PARENT = $null
    [object] $MAPPED = $null
    [object] $NAME = $null
    [object] $DESCRIPTION = $null
    [object] $CATEGORY = $null
    [object] $OBJECTFILENAME = $null
    [object] $OBJECT = $null
    [object] $OBJECTCONFIGFILENAME = $null
    [object] $OBJECTCONFIG = $null
    [object] $TEMPLATEFILENAME = $null
    [object] $TEMPLATE = $null
    [object] $DATAFILENAME = $null
    [object] $DATA = $null
    [object] $LABEL = $null
    [object] $OWNER = $null
    [object] $PARTIAL = $null
    static [object] $instance = $null

    static TransformInfoData() {
        [TransformInfoData]::instance = [TransformInfoData]::new().jinit_TransformInfoData_0()
    }

    [void] initFields_TransformInfoData() {
        $this.PARENT = 'TRANSFORM_INFO_PARENT'
        $this.MAPPED = 'TRANSFORM_INFO_MAPPED'
        $this.NAME = 'TRANSFORM_INFO_NAME'
        $this.DESCRIPTION = 'TRANSFORM_INFO_DESCRIPTION'
        $this.CATEGORY = 'TRANSFORM_INFO_CATEGORY'
        $this.OBJECTFILENAME = 'TRANSFORM_INFO_OBJECTFILENAME'
        $this.OBJECT = 'TRANSFORM_INFO_OBJECT'
        $this.OBJECTCONFIGFILENAME = 'TRANSFORM_INFO_OBJECTCONFIGFILENAME'
        $this.OBJECTCONFIG = 'TRANSFORM_INFO_OBJECTCONFIG'
        $this.TEMPLATEFILENAME = 'TRANSFORM_INFO_TEMPLATEFILENAME'
        $this.TEMPLATE = 'TRANSFORM_INFO_TEMPLATE'
        $this.DATAFILENAME = 'TRANSFORM_INFO_DATAFILENAME'
        $this.DATA = 'TRANSFORM_INFO_DATA'
        $this.LABEL = 'TRANSFORM_INFO_LABEL'
        $this.OWNER = ('OWNER_' + $this.NAME)
        $this.PARTIAL = ('PARTIAL_' + $this.NAME)
    }
    static [object] getInstance_0() {
        return [TransformInfoData]::instance
        return $null
    }
    [object] jinit_TransformInfoData_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoData()
        return $this
    }
}


