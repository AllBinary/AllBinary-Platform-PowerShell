# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property.font

class FontFamilyData : JObject {
    [object] $NAME = $null
    [object] $VALUE = $null
    static [object] $instance = $null

    static FontFamilyData() {
        [FontFamilyData]::instance = [FontFamilyData]::new().jinit_FontFamilyData_0()
    }

    [void] initFields_FontFamilyData() {
        $this.NAME = 'FONT_FAMILY_NAME'
        $this.VALUE = 'font-family'
    }
    static [object] getInstance_0() {
        return [FontFamilyData]::instance
        return $null
    }
    [object] jinit_FontFamilyData_0() {
        $this.jinit_JObject_0()
        $this.initFields_FontFamilyData()
        return $this
    }
}


