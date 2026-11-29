# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property

class CssPropertyData : JObject {
    [object] $NAME = $null
    [object] $VALUES = $null
    static [object] $instance = $null

    static CssPropertyData() {
        [CssPropertyData]::instance = [CssPropertyData]::new().jinit_CssPropertyData_0()
    }

    [void] initFields_CssPropertyData() {
        $this.NAME = 'CSS_PROPERTY_NAME'
        $this.VALUES = 'CSS_PROPERTY_VALUES'
    }
    static [object] getInstance_0() {
        return [CssPropertyData]::instance
        return $null
    }
    [object] jinit_CssPropertyData_0() {
        $this.jinit_JObject_0()
        $this.initFields_CssPropertyData()
        return $this
    }
}


