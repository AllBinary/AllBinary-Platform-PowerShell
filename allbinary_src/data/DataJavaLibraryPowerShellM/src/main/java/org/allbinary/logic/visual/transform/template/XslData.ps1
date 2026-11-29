# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template

class XslData : JObject {
    [object] $NAME = $null
    [object] $ROOT_IMPORT_URI = $null
    static [object] $instance = $null

    static XslData() {
        [XslData]::instance = [XslData]::new().jinit_XslData_0()
    }

    [void] initFields_XslData() {
        $this.NAME = 'XSL_NAME'
        $this.ROOT_IMPORT_URI = 'ROOT_IMPORT_URI'
    }
    static [object] getInstance_0() {
        return [XslData]::instance
        return $null
    }
    [object] jinit_XslData_0() {
        $this.jinit_JObject_0()
        $this.initFields_XslData()
        return $this
    }
}


