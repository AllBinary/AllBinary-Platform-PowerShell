# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies

class BodyData : JObject {
    [object] $NAME = $null
    [object] $VIEWNAMEKEY = $null
    [object] $MIN = 0
    static [object] $instance = $null

    static BodyData() {
        [BodyData]::instance = [BodyData]::new().jinit_BodyData_0()
    }

    [void] initFields_BodyData() {
        $this.NAME = 'BODY_NAME'
        $this.VIEWNAMEKEY = 'Body'
        $this.MIN = 0
    }
    [object] jinit_BodyData_0() {
        $this.jinit_JObject_0()
        $this.initFields_BodyData()
        return $this
    }
    static [object] getInstance_0() {
        return [BodyData]::instance
        return $null
    }
}


